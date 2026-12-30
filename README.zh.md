<p align="right"><a href="README.md">English</a> · 中文</p>

<p align="center"><img src="docs/screenshots/icon.png" width="80" alt="Tutti App 图标"></p>
<h1 align="center">Tutti</h1>
<p align="center"><strong>Mac 菜单栏里的音频与显示器控制工具。</strong><br>让耳机和音箱同时播放，为每个应用选择输出，在同一个面板调节显示器亮度。</p>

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
  <img src="docs/screenshots/mac-sound-displays.png" width="780" alt="左侧浅色面板展示扬声器、Studio Display、HomePod 和 AirPods Max 输出、各应用音量，以及 Music 路由至 AirPods Max。右侧深色面板展示 Work Desk、Movie Night 和 Studio Mix 预设，以及 Studio Display 的亮度、分辨率、刷新率与主显示器控制。">
</p>

## Tutti 可以做什么？

- **让多个设备同时播放，不再有回声重影。** 在菜单栏勾选耳机、本地扬声器，以及 AirPlay 与 HomePod（含立体声对、家庭影院、Apple TV 与密码保护的 AirPlay 2 音箱），就能一起播放同一段音频。多设备同播、各设备音量调节与 **HomePod 声音光晕**（audioOS 27.2+）均免费（本地输出需 macOS 13 及以上；AirPlay 与 HomePod 需 AirPlay 2 设备、macOS 14.4 及以上并开启系统音频录制权限）。Pro 可将两台独立 AirPlay 音箱拆分为 2.0 立体声，用麦克风一次测算并自动对齐多音箱延迟，并支持 ±1 ms 精细微调。
- **音箱放音乐，耳机开会。** 在 macOS 14.4 及以上，应用路由可以为每个应用单独选择输出设备，包括本地音箱、耳机以及 AirPlay 与 HomePod。给应用加均衡器、调左右平衡或加载 Audio Unit 需要 Pro。
- **一键切换场景，或让场景自动切换。** 在 macOS 15 及以上，可以免费调节受支持显示器的亮度与显示模式。用 Pro **预设**一并保存音频输出、麦克风、单应用设置，以及每台显示器的亮度、分辨率、刷新率和**停用副屏**状态；也可以只保存显示器、麦克风或单个应用（不必绑定音箱），随时编辑**预设内容**不打断当前播放，发起到点自动恢复的**临时切换**，或交由**场景自动化**按条件自动切换与恢复。
- **保持唤醒与定时执行，全部免费。** 右键菜单栏图标即可开启**保持唤醒**（保持屏幕常亮或仅保持系统运行，MacBook 默认低于 20% 电量自动保护），或设定**定时执行**自动暂停播放并静音、静音所有输出或立即息屏。

## 菜单栏图标状态

<p align="center">
  <img src="docs/screenshots/menu-icon-states.png" width="560" alt="浅色与深色 macOS 菜单栏下的 Tutti 7 态图标，从左到右依次为：未静音 0% 平波、低音量（≤50%）、高音量（>50%）、固定红色静音、毛玻璃环自动化运行中、顺时针环形进度条倒计时胶囊，以及最后 1 分钟琥珀色提醒。">
</p>

| 分组 | 状态 | 说明 |
|---|---|---|
| **音量与静音** | **未静音 0%** | 平波，正常黑/白显示（不变红） |
| | **低音量（≤50%）** | 短波，音量高于 0% 至 50% |
| | **高音量（>50%）** | 全波，音量高于 50% |
| | **静音** | 固定红色平波 |
| **自动化与倒计时** | **自动化运行中** | 半透明毛玻璃环：场景自动化或不限时保持唤醒 |
| | **倒计时胶囊** | 顺时针环形进度条：临时预设、定时执行、睡眠定时等 |
| | **最后 1 分钟提醒** | 最后 60 秒内，进度环与倒计时文字转为琥珀色 |

可在 **设置 → 自动化** 中隐藏菜单栏状态环与倒计时显示，不影响自动化执行；**设置 → 图标** 支持默认齐奏与 11 款乐器/音符共 12 款图标，均沿用同一套 7 态提示。

## 安装

[下载最新版 DMG](https://github.com/BarryBarrywu/tutti/releases/latest/download/Tutti.dmg)，将 Tutti 拖入「应用程序」后打开。也可以使用 Homebrew：

```bash
brew install --cask brewforge/extras/tutti
```

点击菜单栏图标，选择要使用的输出；勾选多个设备即可一起播放，再统一或分别调整音量。Tutti 会自动检查更新，[版本说明](https://github.com/BarryBarrywu/tutti/releases)记录每次更新的变化。已有 Pro 用户可免费升级到 2.5。

## 日常控制，也在同一个面板

- **输出与声音处理：** 支持本地设备以及 AirPlay 与 HomePod（含立体声对、家庭影院与 Apple TV，可与本地音箱同播、独播或通过应用路由单独推送），并提供逐设备六段 EQ、离线耳机校正曲线、左右平衡、可排序的 Audio Unit 效果链，以及**自动延迟校准**（Pro：在**设置 → 设备 → 声音 → 输出处理 → 延迟校准**用 Mac、USB 或 iPhone 麦克风一次测量自动计算差值并直接试听校准前后对比，调节输出延迟时按住 **Option** 键可按 ±1 ms 精细微调）。若第三方 Audio Unit 插件导致意外退出，下次启动会自动隔离停用并保留预设与配置（随时可点**重试**）；若仅插件界面异常，声音不受影响，会自动切换为**通用参数**。
- **AirPlay 与 HomePod：** 支持直连 HomePod、立体声对、家庭影院、Apple TV 以及开启密码保护的 AirPlay 2 音箱（密码安全保存至 Mac 钥匙串，右键菜单可随时**忘记密码**）。内置免费的 **HomePod 声音光晕**（需 audioOS 27.2+ 并在「家庭」App 开启），支持同步 Apple Music / Spotify 专辑封面或选用内置氛围色板与自定义颜色；支持 HomePod 双向实体音量同步、外部设备接管时自动让位（可在**设置 → 设备 → AirPlay** 开关**允许其他设备接管**），以及全局三档**缓冲延迟**（**低延迟 120 ms** / **标准 250 ms，推荐** / **稳定 500 ms**）。Pro 还支持将两台独立 AirPlay 音箱拆分为 2.0 立体声，无需在「家庭」App 配对，且由**预设**记住左右声道角色。
- **应用：** 单独调节音量、Turbo 增益和应用路由均免费。Pro 可为每个应用添加均衡器、左右平衡以及 Apple 和第三方 Audio Unit（同样具备 Audio Unit 崩溃自动隔离保护）。声音先经过应用效果链，再应用该应用的音量与 Turbo，最后进入目标输出设备的效果链。耳机校正和同步延迟只用于输出设备。
- **输入与录音：** 一键切换系统麦克风。Pro 的 Input Mix 可将麦克风、支持的虚拟输入和应用混成立体声，供录音软件使用。Split Input 把应用放在 1–2 通道、麦克风与其他输入放在 3–4 通道。
- **显示器：** 单台或整组亮度、跟随内置屏、分辨率、刷新率、现有 HiDPI 模式、主显示器选择、副屏临时停用，以及符合条件的屏幕亮度增益。针对调节亮度或音量时容易黑屏或闪断的外接显示器，可在**设置 → 设备 → 显示器 → 显示器高级设置**将其加入**停用硬件控制 (DDC)** 直接改用软件调暗（macOS 15 及以上，免费）；显示器硬件调光无响应时也会及时停止重试并自动回退至软件调暗。
- **预设、场景自动化、保持唤醒与定时执行：**
  - **预设与临时切换（Pro）：** 可保存输出、麦克风、应用以及每台显示器的亮度、分辨率、刷新率和**停用副屏**状态，也支持仅保存显示器、麦克风或单个应用（不必绑定音箱）。随时修改**预设内容**即时生效且不打断当前播放，也可在面板的**预设**行随时发起**临时切换**，到点自动恢复。
  - **场景自动化（Pro）：** **设置 → 自动化**内置 12 个常见场景模板（台式 Mac 会自动隐藏电池模板），支持按应用、显示器、音频设备、麦克风活动、定时或电源条件自动触发并在条件结束后自动恢复；手动调整始终优先，菜单栏与面板顶栏会同步以光环或倒计时胶囊展示当前状态。
  - **保持唤醒（免费）：** 右键菜单栏图标打开**保持唤醒**，支持**保持屏幕常亮**或允许息屏的**仅保持系统运行**，可按时长或**不限时**运行；MacBook 默认在电量低于 20% 时自动停止保护电池，也可在**设置 → 快捷键**绑定全局快捷键。
  - **定时执行（免费）：** 右键菜单栏图标打开**自动化 → 定时执行**，设定倒计时自动**暂停播放并静音**、**静音所有输出**或**立即息屏**；多个任务同时运行时，状态胶囊显示最快到期的倒计时并支持逐项取消；若倒计时在休眠期间过期，醒来后会自动失效，不会误触发。
- **桌面上的其他控制：** 键盘音量键与亮度键原生接管（macOS 27.3 及以上默认免权限，音量键与亮度键可独立开关）、独立的**音量步长**（**设置 → 设备 → 声音**）与**亮度步长**（**设置 → 设备 → 显示器**，均支持按设备单独设置）、统一在**设置 → 外观 → HUD** 管理的屏幕浮窗提示（总开关**显示 HUD**，并可分别控制**音量与亮度**、**预设切换**、**自动化**和**MIDI 控制器**提示）、Apple Music 和 Spotify 播放控制、自定义设备图标、维持偏好音频设备和音量的音频守护，以及在**设置 → 通用 → 帮助**直达使用指南与功能演示。

更多功能见[官网功能介绍与交互演示](https://tutti.barrybarrywu.com/zh/)。

## Tutti 的日常用法

### 自己用耳机听，学生跟着音箱练

教学或排练时，让同一首伴奏同时从耳机和音箱播放：自己戴着耳机跟随音乐，学生听音箱练习。分别调整耳机与外放音量；如果两边存在时间差，可用**延迟校准**自动测算对齐（或按住 **Option** 键以 ±1 ms 精细微调），再把常用组合保存成预设。

### 用一根推子控制眼前的应用

把 MIDI 推子绑定到「当前前台应用」，切换窗口后，就能用原来的推子调当前应用，不必逐个建立映射。「追平后接管」可避免音量突变。如果用的是 Stream Deck+，还可以用按键切换「工作」和「电影」预设，再用旋钮微调显示器亮度。

### 两台音箱，分别负责左右声道

把桌面左侧的音箱设为左声道，右侧设为右声道——无论是本地音箱，还是两台独立的 AirPlay 音箱（无需在「家庭」App 配对）——再分别调整音量，让两边听起来更均衡。用麦克风跑一次**延迟校准**即可自动对齐并直接试听对比，或按住 **Option** 键以 ±1 ms 微调，再把组合保存成预设，切回时自动恢复各自的左右声道角色。

### 自动切换桌面场景，睡前定时收尾

在**设置 → 自动化**挑一个内置模板，开会时自动切耳机并保持亮屏，拔掉耳机立刻暂停并静音防止外放。跑 AI 任务或下载大文件时，直接从菜单栏开启**保持唤醒**；睡前听歌时设定**定时执行**，到点自动暂停静音并息屏。

### 白天看得清，夜晚不刺眼

户外或窗边光线很强，屏幕开到最高亮度仍然看不清时，可以在符合条件的显示器上开启亮度增益。睡前关灯后，屏幕即使调到最低还是太亮，Extra Dim 能让受支持的屏幕继续变暗。

两种调整都可能影响色彩准确性，进行准确校色时应关闭。

## 了解蓝牙同步的限制

Tutti 可以通过延后出声较快的一路，补偿设备之间相对固定的时间差，但不能让较慢的蓝牙音箱提前出声。部分蓝牙设备可能在切歌、暂停恢复、重连或连续播放时再次不同步，即使保存的延迟数值没有变化。如果反复调整仍无法保持同步，建议尝试有线连接或单设备播放。恢复已保存的设置和一次校准，都不代表之后会持续自动对齐。

[了解蓝牙同步的限制](https://tutti.barrybarrywu.com/zh/blog/fix-bluetooth-audio-delay-mac/)

## 免费与 Pro

**免费，不限使用时间：** 多设备同播（含 AirPlay 与 HomePod 多设备同播、独播、密码保护音箱、**HomePod 声音光晕**与专辑封面同步、双向实体音量同步、外部接管自动让位及三档**缓冲延迟**）、输出设备音量、音频守护、单个 App 音量、Turbo 增益、应用路由、本机显示器亮度与显示模式控制、独立的音量与亮度步长（支持按设备单独设置）、受支持 Apple Silicon Mac 上的副屏临时停用、外接显示器**停用硬件控制 (DDC)** 与无响应自动回退软件调暗（macOS 15+）、**保持唤醒**（含 MacBook 低电量自动保护与全局快捷键）、**定时执行**（倒计时动作），以及 CLI & MCP 的只读状态查询、变化监听、诊断与手动 `keep-awake`／`countdown` 执行。

**Pro 增加：** **预设**（含每台显示器分辨率、刷新率与停用副屏、仅保存局部设置、随时编辑预设内容与**临时切换预设**）、**场景自动化**（12 个内置场景模板、条件触发与自动恢复）、应用效果链（均衡器、左右平衡和 Audio Unit）、输出调音与效果（六段均衡、离线耳机校正、Audio Unit、2.0 立体声拆分［含两台独立 AirPlay 音箱］、左右平衡、自动**延迟校准**与 ±1 ms／±5 ms 延迟微调）、Input Mix／Split Input 录音输入混音、符合条件的显示器亮度增益、自定义全局快捷键、Apple 快捷指令操作、桌面小组件、Raycast、iPhone 遥控、MIDI 控制器、Stream Deck 和 CLI & MCP 写控制操作（含自动化规则管理、临时切换预设及 Pro 写操作的 `--dry-run` 预检）。

Tutti Remote 的 iPhone App 免费下载，遥控需要 Mac 端 Tutti Pro。

**单份 Pro 授权 US$19.99，两份独立授权 US$34.99，均为含税买断。**提供 7 天 Pro 试用，每个授权同时激活 1 台 Mac，并提供 14 天退款。试用结束后，免费功能继续可用。[比较权益与购买 Pro](https://tutti.barrybarrywu.com/zh/#pricing)。

## 实体控制器与自动化

- **内置场景自动化、保持唤醒与定时执行**：在**设置 → 自动化**使用 12 个内置模板配置条件规则，或在面板随时发起**临时切换预设**（Pro）；右键菜单栏即可直接开启**保持唤醒**或**自动化 → 定时执行**（免费）。
- **MIDI 控制器**：通过 USB 或蓝牙连接兼容 CoreMIDI 的 MIDI 1.0 键盘或推子台。在「设置 → 外部控制」开启 MIDI 后，从内置模板选择控件，或用 MIDI Learn 学习新控件。无需与 Tutti 配对。
- **Stream Deck 与 Stream Deck+**：在「设置 → 外部控制」开启 Stream Deck 控制，再到插件设置输入配对码。只在同一台 Mac 上配对，无需开启 iPhone 遥控。可直接在 [Elgato Marketplace](https://marketplace.elgato.com/product/tutti-5a8e8285-f21a-40d7-b611-c15042314b84) 安装插件。
- **[Tutti Remote for iPhone](https://apps.apple.com/app/tutti-remote/id6788375184)**：通过局域网调整输出（iOS 2.1.0 及以上支持 AirPlay 与 HomePod 控制）、设备和 App 音量、音乐播放与显示器亮度。
- **[Raycast](https://www.raycast.com/Barrybarrywu/tutti)**：设置音量、静音或应用预设。
- **Shortcuts、Siri 与 Spotlight**：把切换预设、静音或设置音量接入工作流，详见[使用文档](https://tutti.barrybarrywu.com/zh/docs/)。
- **[CLI & MCP](https://tutti.barrybarrywu.com/zh/docs/#cli-mcp)**：脚本和 AI 助手可用 App 内置的命令行工具或本机 stdio MCP 服务器，不需要配对码。查询状态、监听变化、运行诊断，以及手动**保持唤醒**和**定时执行**（`keep-awake` / `countdown`）均免费；创建或编辑自动化规则、临时切换预设、其他写控制操作及对应 `--dry-run` 预检需要 Tutti Pro。

把 [Agent 接入指南（Agent Setup Instructions）](https://raw.githubusercontent.com/BarryBarrywu/tutti/main/llms.txt) 发给 AI 助手，让它协助安装和接入。已接入的助手可以阅读 [Agent Skill](skills/tutti/SKILL.md)，了解如何使用 Tutti。

## 比较 Tutti、SoundSource、FineTune 与 BetterDisplay

如果想用一个预设同时切换音频设备、应用设置和显示器配置（亮度、分辨率、刷新率与停用副屏），并按场景自动触发与恢复，可以选 Tutti Pro。SoundSource 侧重系统级 Audio Unit 路由与输出分组；想用开源工具调节单个应用的音量和路由，可看 FineTune；需要创建虚拟显示器或自定义分辨率，可看 BetterDisplay。

| 使用需求 | Tutti | SoundSource 6 | FineTune | BetterDisplay 5 |
|---|---|---|---|---|
| 多设备同播 | 同播免费（含 AirPlay 与 HomePod、声音光晕与密码保护音箱）；2.0 声道拆分（含两台独立 AirPlay 音箱）、平衡、自动延迟校准与 ±1 ms 微调需 Pro | 输出分组，含 AirPlay | 多设备路由 | 未列出 |
| 单个应用音量、路由与效果 | 音量、Turbo 和应用路由免费。应用效果链需 Pro，支持均衡器、左右平衡和 Audio Unit | 音量、十段 EQ 与路由 | 音量、十段 EQ 与路由 | 未列出 |
| 输出声音处理与音效 | 六段 EQ、离线耳机校正、Audio Unit 效果链（含崩溃自动隔离） | 耳机均衡器、Audio Unit 音效 | AutoEQ 耳机校正 | 未列出 |
| 录音输入混音 | Input Mix（立体声）与 Split Input（4 通道） | 未列出 | 未列出 | 未列出 |
| 显示器控制 | 亮度、现有显示模式、亮度增益、副屏临时停用、DDC 软件调暗回退 | 未列出 | 未列出 | 亮度、灵活 HiDPI、虚拟屏幕等 |
| 音频与显示器联合预设与场景自动化 | 支持——音频、麦克风、应用及每台显示器亮度/分辨率/刷新率/停用副屏、局部预设、临时切换与场景自动化（Pro）；保持唤醒与定时执行（免费） | 未列出 | 未列出 | 未列出 |
| 配套 iPhone 遥控 App | Tutti Remote | 未列出 | 未列出 | 未列出 |
| 其他特点 | 通过 MIDI 控制器、Stream Deck 和 CLI & MCP 操作声音、显示器与自动化工作流 | 系统级 Audio Unit 路由 | 开源 | 自定义分辨率、虚拟屏幕、画中画与 3D LUT |
| 安装要求 | 无需虚拟音频驱动或系统扩展 | ARK 插件与音频权限 | App 与音频捕获权限 | 安装 App |

「未列出」表示所引官方文档没有宣传该工作流，不代表经过测试确认无法实现。本表对照产品文档，不比较性能或真机兼容性。Tutti 的系统版本与显示器要求仍适用。

Tutti 能力已按 2.5 更新。第三方对照沿用 2026 年 9 月 19 日核对结果，见 [SoundSource 功能](https://rogueamoeba.com/soundsource/)、[安装要求](https://rogueamoeba.com/support/manuals/soundsource/?page=Permissions)、[FineTune 功能与安装](https://github.com/ronitsingh10/FineTune#readme)和 [BetterDisplay 功能](https://github.com/waydabber/BetterDisplay#readme)。

## 兼容性与支持

| 功能 | 要求 |
|---|---|
| 多设备音频输出与设备控制 | macOS 13+ |
| AirPlay 与 HomePod（多设备同播、独播与应用路由） | macOS 14.4+、AirPlay 2 设备（含密码保护音箱）、系统音频录制权限（免费；2.0 立体声拆分、输出效果、延迟、平衡、预设与 Tutti Remote 需 Pro） |
| HomePod 声音光晕 | macOS 14.4+、运行 audioOS 27.2+ 且在「家庭」App 开启声音光晕的 HomePod（免费；跟随封面使用 Apple Music 或 Spotify） |
| 自动延迟校准 | macOS 13+（含 AirPlay 与 HomePod 时需 macOS 14.4+）、Mac、USB 或 iPhone 麦克风与麦克风权限、Tutti Pro |
| 单个应用音量、Turbo 与应用路由 | macOS 14.4+（免费） |
| 应用效果链（均衡器、左右平衡、Audio Unit） | macOS 14.4+（Pro） |
| 输出声音处理（EQ、耳机校正、Audio Unit）与 Input Mix／Split Input | macOS 14.4+（Pro） |
| 显示器控制与停用硬件控制 (DDC) | macOS 15+；可用控制取决于显示器与连接方式 |
| 副屏临时停用 | Apple Silicon Mac、macOS 15+（免费） |
| 保持唤醒与定时执行 | macOS 13+（免费；20% 低电量保护适用于 MacBook） |
| 场景自动化与临时切换预设 | macOS 13+（显示器动作需 macOS 15+；应用动作需 macOS 14.4+；Tutti Pro） |
| 键盘音量键与亮度键 | 音量键需 macOS 13+；亮度键需 macOS 15+ 并开启显示器控制。macOS 27.3+ 默认免权限（无需「系统与 App 保护覆盖」／辅助功能权限）；更早版本默认完整兼容，也可手动切换 |
| MIDI 控制器 | macOS 13+、兼容 CoreMIDI 的 MIDI 1.0 输入、Tutti Pro |
| Stream Deck 插件 | macOS 13+、Stream Deck 软件 7.1+、Tutti Pro。具体动作仍取决于 macOS 版本与硬件支持 |

AirPlay 与 HomePod 支持 HomePod、立体声对、家庭影院与 Apple TV（需 AirPlay 2 设备、macOS 14.4 及以上并开启系统音频录制权限），可与本地音箱同播、独播，或通过应用路由按应用单独推送。在 Tutti 里勾选支持多设备同播、应用路由以及 Pro 输出效果（EQ、Audio Unit、延迟与左右平衡）；在 HomePod 顶部触控加减音量时 Tutti 滑杆会实时同步，其他设备或 Siri 接管该音箱时 Tutti 会优雅让位且不打断同时播放的本地音箱（可在**设置 → 设备 → AirPlay** 开关**允许其他设备接管**，或选择 120 / 250 推荐 / 500 ms 三档全局**缓冲延迟**）。通过 macOS 控制中心切换则走低延迟单设备原生通道，不带输出效果，且 Tutti 会自动让位。主路 AirPlay 同播期间，本地镜像输出的 EQ 与 Audio Unit 会暂停。蓝牙输出可能需要延迟微调；增加延迟不能让较慢的设备提前发声，一次校准也不能阻止后续蓝牙漂移。在 macOS 27.3 及以上版本，键盘音量键与亮度键默认采用免权限原生接管，无需授予「系统与 App 保护覆盖」或辅助功能权限，无繁琐弹窗，菜单栏也不会出现持续蓝标；音量键与亮度键可在「设置 → 快捷键」中独立开关。非 27.3 版本默认采用完整兼容模式（需辅助功能权限），也可在设置中手动切换两种接管方式；如遇其他改键工具冲突，可随时切回完整兼容。

如需在 Tutti 中**直连播放 HomePod**，请检查「家庭」App →「家庭设置」→「扬声器与电视」。Tutti 现已支持「同一网络中的任何人」，并同时支持开启「需要密码」的 AirPlay 2 音箱——在 Tutti 中输入一次密码即会安全保存至 Mac 钥匙串，日后可在音箱右键菜单中点击**忘记密码**清除。受 Apple HomeKit 限制，「仅共享此家庭的用户」（HTTP 403）目前仍不支持，Tutti 会直接给出修改指引而不再反复重试。若在播放中改回「仅共享此家庭的用户」，当前播放可能继续，但 Tutti 无法重新连接。

立体声配对模式不支持输出声音处理。如果第三方 Audio Unit 插件导致 Tutti 意外退出，下次启动时 Tutti 会自动隔离停用该插件并保留预设与配置（提供**重试**入口）；若仅插件自定义界面异常，会自动切至**通用参数**且不影响音频。共享 Audio Unit 宿主首次崩溃时仍可能中断当前播放，第三方插件也可能需要单独授权。录音输入混音已在 M2 Max Mac Studio／macOS 27.0.1 上验证 OBS 33.0.1、IINA 1.5.0 与 Sony ECM-S1。Audition 和腾讯会议尚未验证，QuickTime 重开同一活跃输入可能录到静音。更改通道布局后，可能需要重新选择输入。不能保证跨睡眠连续录音。

亮度增益取决于显示器的 EDR 余量和连接方式，可能影响 HDR 内容与色彩准确性；Tutti 不检测 HDR 内容，也不会自动关闭增益。群组控制、按键、滚轮、Remote 与自动化仍限制在 100% 内。启用前请阅读[兼容性与设置说明](https://tutti.barrybarrywu.com/zh/docs/#upscaling)。

需要帮助？在 Tutti 中打开**设置 → 通用 → 帮助**即可查看使用指南与功能演示，也可以阅读[使用文档](https://tutti.barrybarrywu.com/zh/docs/)、[提交问题](https://github.com/BarryBarrywu/tutti/issues)，或联系 [support@barrybarrywu.com](mailto:support@barrybarrywu.com)。加入 [Discord](https://tutti.barrybarrywu.com/discord) 社区，或在[小红书](https://www.xiaohongshu.com/user/profile/64c9b594000000000e0263f1)、[哔哩哔哩](https://space.bilibili.com/217963572)、[YouTube](https://www.youtube.com/channel/UCMQPgVXHALPedLmt_EhVygw)、[X](https://x.com/BarryBarrywu)、[Instagram](https://www.instagram.com/iambarrywu/)、[Threads](https://www.threads.com/@iambarrywu)、[Reddit](https://www.reddit.com/user/Barrybarrywu/) 与 [Telegram](https://t.me/tuttiapp) 关注更新动态。

Tutti 为闭源软件。本仓库用于下载、版本发布、自动更新元数据和问题反馈。软件按 [EULA](https://tutti.barrybarrywu.com/terms/) 分发。

显示器亮度引擎基于开源项目 [Crisp](https://github.com/didriksg/Crisp)，感谢 didriksg 与项目贡献者。
