require "json"
require "minitest/autorun"
require "open3"
require "tmpdir"
require "webrick"
require "yaml"

class TelegramWorkflowsTest < Minitest::Test
  def setup
    @requests = []
    @server = WEBrick::HTTPServer.new(BindAddress: "127.0.0.1", Port: 0,
      Logger: WEBrick::Log.new(File::NULL), AccessLog: [])
    @server.mount_proc("/") do |req, res|
      @requests << [req.request_method, req.path, req.query]
      res.body = '{"ok":true}'
    end
    @thread = Thread.new { @server.start }
  end

  def teardown
    @server.shutdown
    @thread.join
  end

  def run_workflow(name, inputs, event = {})
    workflow = YAML.load_file(File.join(__dir__, "../workflows/telegram-#{name}.yml"))
    job = workflow.fetch("jobs").fetch("notify")
    Dir.mktmpdir do |dir|
      event_path = File.join(dir, "event.json")
      File.write(event_path, JSON.generate(event))
      env = {"GITHUB_EVENT_PATH" => event_path, "GITHUB_OUTPUT" => File.join(dir, "output"), "MOCK_ORIGIN" => "http://127.0.0.1:#{@server.config[:Port]}"}
      job.fetch("steps").each do |step|
        values = job.fetch("env", {}).merge(step.fetch("env", {})).transform_values do |value|
          value.start_with?("${{") ? inputs.fetch(value) : value
        end
        # Keep both external services offline while sending real HTTP requests with curl.
        harness = <<~'BASH'
          curl() {
            local arg
            local rewritten=() count=0
            for arg in "$@"; do
              case "$arg" in
                https://api.telegram.org/botTEST_TOKEN/*)
                  arg="$MOCK_ORIGIN/${arg#https://api.telegram.org/}"
                  count=$((count + 1)) ;;
                http://*|https://*) return 90 ;;
              esac
              rewritten+=("$arg")
            done
            [[ "$count" = 1 ]] || return 91
            command curl --disable --noproxy '*' "${rewritten[@]}"
          }
          gh() {
            [[ "$*" = 'release download --repo BarryBarrywu/tutti --pattern Tutti-2.1.0.zip --pattern Tutti.dmg -- v2.1.0' ]] || return 92
            printf 'zip data' > Tutti-2.1.0.zip
            printf 'disk image' > Tutti.dmg
          }
        BASH
        assert step.key?("run"), "Expected an inline command for #{step['name']}"
        output, status = Open3.capture2e(env.merge(values), "bash", "-eo", "pipefail",
          "-c", harness + step.fetch("run"), chdir: dir)
        assert status.success?, "#{step['name']} failed: #{output}"
      end
    end
  end

  def test_issue_comment_reaches_support_group_as_plain_text
    url = "https://github.com/BarryBarrywu/tutti/issues/123#issuecomment-456"
    title = %q{Volume & "USB" <left>}
    event = {"issue" => {"number" => 123, "title" => title},
             "comment" => {"user" => {"login" => "audio-user"}, "html_url" => url}}
    run_workflow("issue-comment", {
      "${{ secrets.TELEGRAM_TOKEN }}" => "TEST_TOKEN",
      "${{ vars.TELEGRAM_SUPPORT_CHAT_ID }}" => "-100123"
    }, event)
    assert_equal 1, @requests.size
    method, path, form = @requests.first
    assert_equal ["POST", "/botTEST_TOKEN/sendMessage"], [method, path]
    assert_equal "-100123", form["chat_id"]
    assert_equal "New public Issue comment from @audio-user\n\n#123 · #{title}\n#{url}", form["text"].to_s.force_encoding("UTF-8")
    assert_equal({"is_disabled" => true}, JSON.parse(form.fetch("link_preview_options")))
    refute form.key?("parse_mode")
  end

  def test_release_posts_announcement_and_both_installers_to_channel
    run_workflow("release", {
      "${{ github.event.release.tag_name || inputs.tag }}" => "v2.1.0",
      "${{ secrets.TELEGRAM_TOKEN }}" => "TEST_TOKEN",
      "${{ secrets.GITHUB_TOKEN }}" => "FAKE_GITHUB_TOKEN"
    })
    assert_equal ["sendMessage", "sendDocument", "sendDocument"].map { |name| ["POST", "/botTEST_TOKEN/#{name}"] },
      @requests.map { |method, path, _| [method, path] }
    forms = @requests.map(&:last)
    forms.each { |form| assert_equal "-1003724503153", form["chat_id"] }
    assert_equal "🎉 Tutti v2.1.0 is out\n\nhttps://github.com/BarryBarrywu/tutti/releases/tag/v2.1.0",
      forms.first["text"].to_s.force_encoding("UTF-8")
    assert_equal({"is_disabled" => true}, JSON.parse(forms.first.fetch("link_preview_options")))
    assert_equal [["Tutti-2.1.0.zip", "zip data"], ["Tutti.dmg", "disk image"]],
      forms.drop(1).map { |form| [form.fetch("document").filename, form.fetch("document").to_s] }
  end
end
