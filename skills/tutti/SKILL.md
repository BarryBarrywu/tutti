---
name: tutti
description: Read and control Tutti on this Mac. Use for Tutti volume, mute, display brightness and modes, Presets, Keep Awake, Countdown Actions, Automation Rules, Timed Presets, audio output or microphone selection, per-app audio, Now Playing, and CLI or MCP troubleshooting.
---

# Tutti

Use the installed Tutti MCP tools when your client provides them. Otherwise,
use the bundled CLI. Find it with `command -v tutti` or use
`/Applications/Tutti.app/Contents/Helpers/tutti` when the app is installed there.
Run `tutti --help` for the command syntax.

## Before acting

1. Read `tutti_get_status`, `tutti://status`, or `tutti status --json` for the live
   Remote Snapshot. It includes master volume and mute, outputs, Presets,
   displays, inputs, sounding apps, Now Playing, and Pro status.
2. Use an exact target ID from that snapshot. A full name works when it matches
   one target. On `ambiguousTarget`, use the returned `candidateIDs` to identify
   the requested target. Ask the user if the ID still cannot be determined.
3. Match the action to the request. Absolute levels take integer percentages
   from 0 to 100. Master volume and display brightness also accept signed
   percentage-point changes. For CLI writes, use `--dry-run --json` to check
   the resolved target and permission before submitting the command.
4. Read status after an accepted write when you need to verify the resulting
   state. Check the current state before repeating a toggle, step, or track
   change after a timeout.

## Common workflows

| Goal | CLI |
| --- | --- |
| Check the endpoint, permissions, and available hardware | `tutti doctor --json` |
| Wait for a state change | Run `tutti watch` and read one JSON snapshot per line |
| Set the master volume or lower it by five points | `tutti volume 35` or `tutti volume -5` |
| Set one display's brightness | `tutti brightness display "$display_id" 65` |
| Preview a Preset | `tutti preset "$preset_uuid" --dry-run --json` |
| Choose a microphone, then set its volume | `tutti input select "$input_uid"` followed by `tutti input volume 40` |
| Set a sounding app's volume | `tutti app volume "$bundle_id" 25` |
| Seek in Apple Music or Spotify | `tutti media seek 45.5` |

Quote names with spaces. Put flags before the `--` delimiter when a target
begins with `--`.

## Manual Keep Awake and Countdown Actions (free)

Read `automation.keepAwake` and `automation.countdownAction` in `tutti status
--json`, `tutti_get_status` or `tutti://status`. Missing entries are inactive.
Keep Awake reports `mode`, `source` (`manual` or `rule`) and, when timed,
`remainingSeconds`. A countdown reports `action` and `remainingSeconds`.
Check for existing sessions before replacing one. A new start replaces the
manual session of the same kind. Preview first with `--dry-run --json` or
`"dryRun":true`. Submit only the requested action and recheck status.

```sh
tutti keep-awake start system 1h
tutti keep-awake extend 15m
tutti keep-awake stop
tutti countdown start pauseAndMute 30m
tutti countdown extend 15m
tutti countdown stop
```

Use `tutti_keep_awake` with `{"action":"start","mode":"system","duration":"1h"}`
for background work. `display` also keeps the display on. Omitting duration
starts an indefinite session. Prefer a bounded timer and stop only a session
you still intend to end. Stopping a manual override reveals matching rules.
Stopping rule-only Keep Awake yields that field until the triggers reset.
Battery protection can refuse a start or end an active session.

Use `tutti_countdown` with `{"action":"start","effect":"sleepDisplay","duration":"15m"}`.
Choose one effect from `pauseAndMute`, `muteAllOutputs`, `sleepDisplay`.
Pause only affects active playback. The display request leaves the system
running. Both tools accept `{"action":"extend","duration":"15m"}` to add time
to a manual timer's existing deadline, or `{"action":"stop"}`. Use positive
whole minutes (`m`) or hours (`h`). Recheck status before retrying an extension.
Quit clears manual sessions. Wake ends indefinite manual Keep Awake and drops
expired actions without running them.

## Automation Rules and Timed Presets (Pro writes)

1. Start with `tutti status --json` or `tutti_get_status`. Inspect
   `automation.displays` (currentMode, supportedModes, isMain, canDisconnect),
   `automation.presets` (outputs, input, apps, displays with displayMode and
   disconnected), `automation.rules` and `automation.running` (highest priority
   first, timed and remainingSeconds). Use exact UUIDs and live hardware IDs.
   Presets may contain only displays, input or apps. Inspect **both** Presets
   when the rule switches on exit. Edit a shared Preset in Tutti with the
   user's approval. Never place display effects, disconnection or app mute
   actions directly on the rule.
2. Preview every write with `--dry-run --json` or `"dryRun":true`. Check
   affected members, especially mode switches and disconnections. Show the
   preview and ask for explicit user confirmation before submitting. When
   confirmed, repeat the same command without `--dry-run` or with
   `"dryRun":false`. Keep `--disabled` for a draft. Read fresh status to
   verify. If hardware changes or validation fails, inspect status, correct
   the cause, and preview again. Never bypass Main Display or last usable
   display protection.
3. Use `tutti automation list --json` for rule UUIDs and running scenes.
   `end` cancels the highest-priority active scene and restores untouched
   changes. A Timed Preset takes priority over rules.

Use a complete rule object for create and update. Replace the example UUID
and bundle identifier with the user's actual targets.

```sh
rule='{"name":"Game","presetId":"11111111-1111-4111-8111-111111111111","trigger":{"type":"app","bundleId":"example.game","mode":"running"},"preconditions":[],"exit":{"when":"triggerEnds","action":"restore"}}'
tutti automation create "$rule" --disabled --dry-run --json
tutti automation update "$rule_id" "$rule" --dry-run --json
tutti automation enable "$rule_id" --dry-run --json
tutti automation disable "$rule_id" --dry-run --json
tutti automation delete "$rule_id" --dry-run --json
tutti preset "$preset_uuid" --for 15m --dry-run --json
tutti automation end --dry-run --json
```

Creation defaults to enabled. Updates preserve enabled state. Omit read-only
`id` and `enabled` from rule input. Optional `preconditions` is a flat array of
triggers that must all match. Choose one trigger shape per condition.

| type | Fields |
| --- | --- |
| app | bundleId, mode (`running` or `frontmost`) |
| display | external display id, connected (boolean) |
| audio | device id (UID), direction (`input` or `output`), connected (boolean) |
| microphone | active (boolean), optional input id for a specific microphone |
| schedule | start and optional end in local minutes after midnight (0–1439), days as ISO weekdays (1 Monday to 7 Sunday) |
| power | source (`ac` or `battery`), only if status includes automation.power |

Set `exit.when` to `triggerEnds`, `duration` (include `"duration":"30m"` or
`"duration":"2h"`) or `never` (apply once with `"action":"restore"` as a
placeholder). A point schedule without end needs duration or never. For a
real exit choose `"action":"restore"` or `"action":"switchPreset"` with
`targetPresetId`. Durations are positive whole minutes or hours.

`presetId` is optional. A rule needs a Preset, `keepAwakeMode` (`system` or
`display`), `enterActions` or `exitActions`. Use a nonempty array of unique
countdown effects for instant actions. `pauseAndMute` includes muting. A
one-shot rule (`never`) can use `enterActions` and cannot hold Keep Awake or
run exit effects. Use `never` for point schedules or audio disconnect actions.
A sustained rule can combine a Preset, Keep Awake and `exitActions`, or use
exit effects alone. `switchPreset` requires an entry Preset.

```json
{"name":"Build","trigger":{"type":"app","bundleId":"example.build","mode":"running"},"keepAwakeMode":"system","exit":{"when":"triggerEnds","action":"restore"}}
```

```json
{"name":"Bedtime","trigger":{"type":"schedule","start":1410,"days":[1,2,3,4,5,6,7]},"enterActions":["pauseAndMute","sleepDisplay"],"exit":{"when":"never","action":"restore"}}
```

MCP equivalents return `structuredContent.automation`. Use
`tutti_list_automations`, `tutti_control_automation` (action, rule for
create/update, id for update/enable/disable/delete, optional disabled for
create, no id for end), and `tutti_start_timed_preset` (presetId, duration).
Include `dryRun` on both write tools. All operations stay local to Tutti.

## Output and recovery

Commands use readable output in a terminal where applicable. Use `--json` for
machine-readable output regardless of the terminal. Piped data commands output
compact JSON. `watch` emits newline-delimited JSON. `skill` prints this Markdown
offline. Read diagnostic errors from stderr, and use the recovery `hint`.
`doctor` writes its diagnostic report to stdout even when it exits nonzero.

| Exit | Meaning |
| --- | --- |
| `0` | Success |
| `2` | `invalidArguments` |
| `3` | `appNotRunning` |
| `4` | `localControlDisabled` |
| `5` | `unauthorized` |
| `6` | `protocolMismatch` |
| `7` | `unavailable` |
| `8` | `proRequired` |
| `9` | `notFound` |
| `10` | `ambiguousTarget` |

For `appNotRunning`, ask the user to open Tutti. For `localControlDisabled`,
ask them to enable **CLI & MCP** under **Settings → Controllers**. Status,
watch, diagnostics, manual Keep Awake and Countdown Actions are free. Other
writes and their dry runs require Tutti Pro.
Use `doctor` to investigate a connection or permission issue.

## MCP

Configure a local stdio server with the absolute path to `tutti` as its command
and `["mcp"]` as its arguments. Use `tools/list` to discover the current input
schemas. Read `structuredContent.snapshot`,
`structuredContent.automation`, `structuredContent.report`, or `structuredContent.plan` on success. When
`isError` is true, read `structuredContent.error.code` and its `hint`.
