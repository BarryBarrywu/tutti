<p align="right"><a href="README.md">English</a> · 中文</p>

<p align="center"><img src="docs/screenshots/icon.png" width="80" alt="Tutti App 图标"></p>
<h1 align="center">Tutti</h1>
<p align="center"><strong>Mac 声音与显示器控制中心。</strong><br>一桌设备，一拍即合。</p>

<p align="center">
  <a href="https://github.com/BarryBarrywu/tutti/releases/latest/download/Tutti.dmg"><strong>下载 Mac 版</strong></a> ·
  <a href="https://tutti.barrybarrywu.com/zh/">官网</a> ·
  <a href="https://tutti.barrybarrywu.com/zh/docs/">使用文档</a>
</p>
<p align="center">
  <img src="https://img.shields.io/github/v/release/BarryBarrywu/tutti?style=flat-square&color=blue&label=release" alt="版本">
  <img src="https://img.shields.io/badge/macOS-13.0+-000000?style=flat-square&logo=apple&logoColor=white" alt="macOS 13+">
  <img src="https://img.shields.io/github/downloads/BarryBarrywu/tutti/total?style=flat-square&color=orange&label=downloads" alt="下载量">
  <img src="https://img.shields.io/badge/Pro-one--time_purchase-38bdf8?style=flat-square" alt="Pro 一次买断">
</p>
<p align="center"><sub>无需虚拟音频驱动或系统扩展</sub></p>

<p align="center">
  <img src="docs/screenshots/mac-sound-displays.png" width="780" alt="Tutti 2.0 浅色与深色面板：分类导航、多设备输出与六段输出 EQ、耳机校正和 Audio Unit 效果链、单个 App 音量、预设与显示器亮度控制">
</p>

## Tutti 2.2 新功能

已有 Pro 用户可免费升级 2.2。[查看更新说明](https://github.com/BarryBarrywu/tutti/releases)。

- **应用路由免费开放，原应用均衡器并入 Pro 应用效果链。** 现在可以免费为每个应用指定输出。新的应用效果链支持均衡器、左右平衡以及 Apple 和第三方 Audio Unit。旧版非平直的均衡器设置会自动迁移。未开通 Pro 时，迁移后的均衡器保持停用、保留参数，无需升级也可移除。
- **Tutti Pro 支持 MIDI 控制器。** 用 12 款内置控制器模板或 MIDI Learn 绑定推子、旋钮和按钮。「当前前台应用」映射随前台应用切换，「追平后接管」会等推子追上当前音量后再接管。Tutti 通过 CoreMIDI 单向接收信号并显示原生屏幕提示，不驱动硬件 LED 或电动推子。
- **Stream Deck 插件 1.0.0.0。** 插件作为本机控制器，仅与同一台 Mac 上的 Tutti 配对。按键可以调节音量、静音、改变显示器亮度和切换预设。Stream Deck+ 旋钮可以逐格微调，触控条会显示当前数值，并附有适用于 Stream Deck+ 的入门配置（Starter Profile）。插件正在 Elgato Marketplace 审核中，上架后可免费下载。控制操作需要 Tutti Pro。
- **统一效果控件，设置可搜索。** 展开应用或输出设备可使用相同的效果控件，点击效果会打开对应的「声音处理」窗口。在设置中按 **⌘F** 即可搜索选项。「控制器」页面集中管理 iPhone 遥控、Stream Deck、MIDI 以及命令行与 MCP。
- **播放和控制修复。** 输出设备启用 Audio Unit 时，打开或关闭终端等使用默认音频路由的应用不再导致播放短暂停顿。此次更新也改善了共享 Audio Unit 宿主异常后的恢复，修复快捷指令重复静音的行为，并让 CLI & MCP 诊断只检查隐私权限状态，不发起授权请求。

## 为什么选择 Tutti？

### 让每台音箱各司其职

多个输出一起播放，还能分别调整。可以把左声道交给一台音箱、右声道交给另一台，调整每台设备的左右平衡，或给较快的输出增加延迟，以匹配较慢的设备。延迟微调不能让蓝牙音频提前到达。

### 声音和屏幕，一起切换场景

用一个预设保存音频输出、音量、App 设置、显示器选择和亮度。看电影时使用音箱并调暗屏幕，工作时再恢复另一套输出与亮度，不必逐项重新设置。分辨率、刷新率和主显示器变更仍仅供本机手动控制，不保存进预设。

### 坐在沙发上，也能控制整套设备

通过局域网，用 iPhone 上的 [Tutti Remote](https://apps.apple.com/app/tutti-remote/id6788375184) 选择输出、调整设备和 App 音量、控制音乐播放或改变显示器亮度。

## 日常控制，也在同一个面板

- **输出与声音处理：** 多设备同播、逐设备六段 EQ、离线耳机校正曲线，以及可排序的 Audio Unit 效果链。
- **应用：** 单独调节音量、Turbo 增益和应用路由均免费。Pro 可为每个应用添加均衡器、左右平衡以及 Apple 和第三方 Audio Unit。声音先经过应用效果链，再应用该应用的音量与 Turbo，最后进入目标输出设备的效果链。耳机校正和同步延迟只用于输出设备。
- **输入与录音：** 一键切换系统麦克风。Pro 的 Input Mix 可将麦克风、支持的虚拟输入和应用混成立体声，供录音软件使用。Split Input 把应用放在 1–2 通道、麦克风与其他输入放在 3–4 通道。
- **显示器：** 单台或整组亮度、跟随内置屏、分辨率、刷新率、现有 HiDPI 模式、主显示器选择、副屏临时停用，以及符合条件的屏幕亮度增益。
- **桌面上的其他控制：** Apple Music 和 Spotify 播放控制、自定义设备图标，以及维持偏好音频设备和音量的设备守护。

更多功能见[官网功能介绍与交互演示](https://tutti.barrybarrywu.com/zh/)。

## Tutti 的日常用法

### 下班后，把桌面切换成小影院

工作时用耳机、保持适合阅读的屏幕亮度。晚上切换到提前保存的「电影」预设，换成音箱、恢复常用音量，同时调暗屏幕。坐到沙发上，再用 iPhone 调整声音和亮度。

### 自己用耳机听，学生跟着音箱练

教学或排练时，让同一首伴奏同时从耳机和音箱播放：自己戴着耳机跟随音乐，学生听音箱练习。分别调整耳机与外放音量；如果两边存在时间差，可以给较快的输出增加延迟，再把常用组合保存成预设。

### 音箱放音乐，耳机接电话

通过免费的应用路由把会议应用指定到耳机，音乐仍通过音箱播放。两者的音量可以分开调，不用改 Mac 主音量。开通 Pro 后，即使多个应用共用同一个输出，也可以只给音乐应用加均衡器。

### 用一根推子控制眼前的应用

把 MIDI 推子绑定到「当前前台应用」，切换窗口后，就能用原来的推子调当前应用，不必逐个建立映射。「追平后接管」可避免音量突变。如果用的是 Stream Deck+，还可以用按键切换「工作」和「电影」预设，再用旋钮微调显示器亮度。

### 两台音箱，分别负责左右声道

把桌面左侧的音箱设为左声道，右侧设为右声道，再分别调整音量，让两边听起来更均衡。如果其中一台播放较慢，可以给较快的一台增加延迟，手动校准后把组合保存成预设。

### 白天看得清，夜晚不刺眼

户外或窗边光线很强，屏幕开到最高亮度仍然看不清时，可以在符合条件的显示器上开启亮度增益。睡前关灯后，屏幕即使调到最低还是太亮，Extra Dim 能让受支持的屏幕继续变暗。

两种调整都可能影响色彩准确性，进行准确校色时应关闭。

## 了解蓝牙同步的限制

Tutti 可以通过延后出声较快的一路，补偿设备之间相对固定的时间差，但不能让较慢的蓝牙音箱提前出声。部分蓝牙设备可能在切歌、暂停恢复、重连或连续播放时再次不同步，即使保存的延迟数值没有变化。如果反复调整仍无法保持同步，建议尝试有线连接或单设备播放。恢复已保存的设置和一次校准，都不代表之后会持续自动对齐。

[了解蓝牙同步的限制](https://tutti.barrybarrywu.com/zh/blog/fix-bluetooth-audio-delay-mac/)

## 安装

[下载最新版 DMG](https://github.com/BarryBarrywu/tutti/releases/latest/download/Tutti.dmg)，将 Tutti 拖入「应用程序」后打开。也可以使用 Homebrew：

```bash
brew install --cask brewforge/extras/tutti
```

点击菜单栏图标，选择要使用的输出；勾选多个设备即可一起播放，再统一或分别调整音量。Tutti 会自动检查更新，[版本说明](https://github.com/BarryBarrywu/tutti/releases)记录每次更新的变化。

## 免费与 Pro

**免费，不限使用时间：** 多设备同播、输出设备音量、设备守护、单个 App 音量、Turbo 增益、应用路由、本机显示器亮度与显示模式控制、受支持 Apple Silicon Mac 上的副屏临时停用，以及 CLI & MCP 的只读状态查询、变化监听与诊断。

**Pro 增加：** 预设、应用效果链（均衡器、左右平衡和 Audio Unit）、输出调音与效果（六段均衡、离线耳机校正、Audio Unit、立体声配对、左右平衡和延迟微调）、Input Mix／Split Input 录音输入混音、符合条件的显示器亮度增益、自定义全局快捷键、Apple 快捷指令操作、桌面小组件、Raycast、iPhone 遥控、MIDI 控制器、Stream Deck 和 CLI & MCP 控制操作。

Tutti Remote 的 iPhone App 免费下载，遥控需要 Mac 端 Tutti Pro。

**单份 Pro 授权 US$19.99，两份独立授权 US$34.99，均为含税买断。**提供 7 天 Pro 试用，每个授权同时激活 1 台 Mac，并提供 14 天退款。试用结束后，免费功能继续可用。[比较权益与购买 Pro](https://tutti.barrybarrywu.com/zh/#pricing)。

## 实体控制器与自动化

- **MIDI 控制器**：通过 USB 或蓝牙连接兼容 CoreMIDI 的 MIDI 1.0 键盘或推子台。在「设置 → 控制器」开启 MIDI 后，从内置模板选择控件，或用 MIDI Learn 学习新控件。无需与 Tutti 配对。
- **Stream Deck 与 Stream Deck+**：在「设置 → 控制器」开启 Stream Deck 控制，再到插件设置输入配对码。只在同一台 Mac 上配对，无需开启 iPhone 遥控。插件仍在商店审核中。
- **[Tutti Remote for iPhone](https://apps.apple.com/app/tutti-remote/id6788375184)**：通过局域网调整输出、设备和 App 音量、音乐播放与显示器亮度。
- **[Raycast](https://www.raycast.com/Barrybarrywu/tutti)**：设置音量、静音或应用预设。
- **Shortcuts、Siri 与 Spotlight**：把切换预设、静音或设置音量接入工作流，详见[使用文档](https://tutti.barrybarrywu.com/zh/docs/)。
- **[CLI & MCP](https://tutti.barrybarrywu.com/zh/docs/#cli-mcp)**：脚本和 AI 助手可用 App 内置的命令行工具或本机 stdio MCP 服务器，不需要配对码。查询状态、监听变化和运行诊断均免费，控制操作需要 Tutti Pro。

把 [Agent 接入指南（Agent Setup Instructions）](https://raw.githubusercontent.com/BarryBarrywu/tutti/main/llms.txt) 发给 AI 助手，让它协助安装和接入。已接入的助手可以阅读 [Agent Skill](skills/tutti/SKILL.md)，了解如何使用 Tutti。

<details>
<summary><strong>展开比较 Tutti、SoundSource、FineTune 与 BetterDisplay</strong></summary>

按实际工作流选择。Tutti 将音频与显示器控制放在一起，下面的工具也有 Tutti 未覆盖的能力。

| 使用需求 | Tutti | SoundSource 6 | FineTune | BetterDisplay 5 |
|---|---|---|---|---|
| 多设备同播 | 支持声道拆分、平衡与延迟微调 | 输出分组，含 AirPlay | 多设备路由 | 未列出 |
| 单个应用音量、路由与效果 | 音量、Turbo 和应用路由免费。应用效果链需 Pro，支持均衡器、左右平衡和 Audio Unit | 音量、十段 EQ 与路由 | 音量、十段 EQ 与路由 | 未列出 |
| 输出声音处理与音效 | 六段 EQ、离线耳机校正、Audio Unit 效果链 | 耳机均衡器、Audio Unit 音效 | AutoEQ 耳机校正 | 未列出 |
| 录音输入混音 | Input Mix（立体声）与 Split Input（4 通道） | 未列出 | 未列出 | 未列出 |
| 显示器控制 | 亮度、现有显示模式、亮度增益、副屏临时停用 | 未列出 | 未列出 | 亮度、灵活 HiDPI、虚拟屏幕等 |
| 声音与显示器亮度联合预设 | 支持 | 未列出 | 未列出 | 未列出 |
| 配套 iPhone 遥控 App | Tutti Remote | 未列出 | 未列出 | 未列出 |
| 其他特点 | 通过 MIDI 控制器、Stream Deck 和 CLI & MCP 操作声音与显示器 | AirPlay 分组、系统级 Audio Unit 路由 | 开源 | 自定义分辨率、虚拟屏幕、画中画与 3D LUT |
| 安装要求 | 无需虚拟音频驱动或系统扩展 | ARK 插件与音频权限 | App 与音频捕获权限 | 安装 App |

「未列出」表示所引官方文档没有宣传该工作流，不代表经过测试确认无法实现。本表对照产品文档，不比较性能或真机兼容性。Tutti 的系统版本与显示器要求仍适用。

Tutti 能力已按 2.2 更新。第三方对照沿用 2026 年 9 月 19 日核对结果，见 [SoundSource 功能](https://rogueamoeba.com/soundsource/)、[安装要求](https://rogueamoeba.com/support/manuals/soundsource/?page=Permissions)、[FineTune 功能与安装](https://github.com/ronitsingh10/FineTune#readme)和 [BetterDisplay 功能](https://github.com/waydabber/BetterDisplay#readme)。

</details>

## 兼容性与支持

| 功能 | 要求 |
|---|---|
| 多设备音频输出与设备控制 | macOS 13+ |
| 单个应用音量、Turbo 与应用路由 | macOS 14.4+（免费） |
| 应用效果链（均衡器、左右平衡、Audio Unit） | macOS 14.4+（Pro） |
| 输出声音处理（EQ、耳机校正、Audio Unit）与 Input Mix／Split Input | macOS 14.4+（Pro） |
| 显示器控制 | macOS 15+；可用控制取决于显示器与连接方式 |
| 副屏临时停用 | Apple Silicon Mac、macOS 15+（免费） |
| MIDI 控制器 | macOS 13+、兼容 CoreMIDI 的 MIDI 1.0 输入、Tutti Pro |
| Stream Deck 插件 | macOS 13+、Stream Deck 软件 7.1+、Tutti Pro。具体动作仍取决于 macOS 版本与硬件支持 |

AirPlay 接收设备不能加入 Tutti 的多输出组。蓝牙输出可能需要延迟微调；增加延迟不能让较慢的设备提前发声。接管键盘音量键与亮度键需要辅助功能权限。

立体声配对模式不支持输出声音处理。共享 Audio Unit 宿主异常仍可能影响多个插件，第三方插件也可能需要单独授权。录音输入混音已在 M2 Max Mac Studio／macOS 27.0.1 上验证 OBS 33.0.1、IINA 1.5.0 与 Sony ECM-S1。Audition 和腾讯会议尚未验证，QuickTime 重开同一活跃输入可能录到静音。更改通道布局后，可能需要重新选择输入。不能保证跨睡眠连续录音。

亮度增益取决于显示器的 EDR 余量和连接方式，可能影响 HDR 内容与色彩准确性；Tutti 不检测 HDR 内容，也不会自动关闭增益。群组控制、按键、滚轮、Remote 与自动化仍限制在 100% 内。启用前请阅读[兼容性与设置说明](https://tutti.barrybarrywu.com/zh/docs/#upscaling)。

需要帮助？查看[使用文档](https://tutti.barrybarrywu.com/zh/docs/)、[提交问题](https://github.com/BarryBarrywu/tutti/issues)，或联系 [support@barrybarrywu.com](mailto:support@barrybarrywu.com)。更新动态见 [Telegram](https://t.me/tuttiapp) 与 [X](https://x.com/BarryBarrywu)。

Tutti 为闭源软件。本仓库用于下载、版本发布、自动更新元数据和问题反馈。软件按 [EULA](https://tutti.barrybarrywu.com/terms) 分发。

显示器亮度引擎基于开源项目 [Crisp](https://github.com/didriksg/Crisp)，感谢 didriksg 与项目贡献者。
