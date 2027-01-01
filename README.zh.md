<p align="right"><a href="README.md">English</a> · 中文</p>

<p align="center"><img src="docs/screenshots/icon.png" width="80" alt="Tutti App 图标"></p>
<h1 align="center">Tutti</h1>
<p align="center"><strong>Mac 菜单栏里的音频与显示器控制工具。</strong><br>让耳机和音箱同时播放，为每个应用选择输出，在同一个面板调节显示器亮度。</p>

<p align="center">
  <a href="https://github.com/BarryBarrywu/tutti/releases/latest/download/Tutti.dmg"><strong>下载 Mac 版</strong></a> ·
  <a href="https://tutti.barrybarrywu.com/zh/">官网</a> ·
  <a href="https://tutti.barrybarrywu.com/zh/docs/">使用文档</a> ·
  <a href="https://github.com/BarryBarrywu/tutti/releases">版本说明</a>
</p>
<p align="center">
  <img src="https://img.shields.io/github/v/release/BarryBarrywu/tutti?style=flat-square&color=blue&label=release" alt="版本">
  <img src="https://img.shields.io/badge/macOS-13.0+-000000?style=flat-square&logo=apple&logoColor=white" alt="macOS 13+">
  <img src="https://img.shields.io/github/downloads/BarryBarrywu/tutti/total?style=flat-square&color=orange&label=downloads" alt="下载量">
</p>
<p align="center"><sub>无需虚拟音频驱动或系统扩展</sub></p>

<p align="center">
  <img src="docs/screenshots/mac-sound-displays.png" width="780" alt="浅色与深色菜单栏面板展示含 HomePod 与 AirPods Max 的多设备输出、单应用音量与路由、预设以及 Studio Display 亮度与显示模式控制。">
</p>

## 安装

[下载最新版 DMG](https://github.com/BarryBarrywu/tutti/releases/latest/download/Tutti.dmg) 并将 Tutti 拖入「应用程序」，或使用 Homebrew 安装：

```bash
brew install --cask brewforge/extras/tutti
```

点击菜单栏图标勾选一个或多个输出即可同播，统一或分别调音量；App 会自动检查更新，已有 Pro 用户免费升级 2.x。

## Tutti 可以做什么

- **多设备同播与 AirPlay / HomePod：** 本地多设备同播、逐设备音量限制（音量上限与固定音量，免费），以及 AirPlay 2 与 HomePod（含立体声对、家庭影院、Apple TV、密码保护音箱与免费 HomePod 声音光晕）；Pro 增 2.0 立体声拆分与麦克风自动延迟校准（±1 ms 微调）。
- **单应用音量、路由与效果：** 单应用音量、Turbo 增益与应用路由免费（支持本地音箱、耳机及 AirPlay / HomePod）；Pro 增单应用 EQ、左右平衡与 Audio Unit（含崩溃自动隔离）。
- **输出调音与录音混音（Pro）：** 逐输出 6 段 EQ、离线耳机校正、可排序 Audio Unit 效果链，以及录音用 Input Mix（立体声）与 Split Input（4 通道）。
- **显示器控制（macOS 15+）：** 亮度、分辨率/刷新率、现有 HiDPI 模式、主屏选择、副屏临时停用、停用硬件控制 (DDC) 与自动软件调暗回退（免费）；Pro 增符合条件屏幕的亮度增益。
- **预设、场景自动化与定时：** 保持唤醒（含 MacBook 20% 低电量保护）与定时执行免费；Pro 增音画联合预设、局部/临时预设与 12 套内置场景自动化模板（条件结束自动恢复）。
- **硬件与 AI 控制：** 键盘音量/亮度键原生接管（macOS 27.3+ 默认免权限）、[Tutti Remote for iPhone](https://apps.apple.com/app/tutti-remote/id6788375184)、MIDI 控制器、[Stream Deck+](https://marketplace.elgato.com/product/tutti-5a8e8285-f21a-40d7-b611-c15042314b84)、[Raycast](https://www.raycast.com/Barrybarrywu/tutti)、快捷指令，以及 [CLI & MCP](https://tutti.barrybarrywu.com/zh/docs/automation/#cli-mcp)。

AI 助手可通过 [Agent 接入指南](https://raw.githubusercontent.com/BarryBarrywu/tutti/main/llms.txt) 完成安装与接入，并阅读 [Agent Skill](skills/tutti/SKILL.md) 了解具体用法。

完整交互演示见[官网](https://tutti.barrybarrywu.com/zh/)，[菜单栏图标状态](https://tutti.barrybarrywu.com/zh/docs/troubleshooting/#f26)与详细说明见[使用文档](https://tutti.barrybarrywu.com/zh/docs/)。

## 免费与 Pro

- **免费，不限使用时间：** 核心多设备同播（含 AirPlay 2 / HomePod 与声音光晕）、逐设备音量限制（音量上限与固定音量）、单应用音量/Turbo 增益/应用路由、音频守护、显示器亮度/显示模式/副屏临时停用/DDC 软件调暗回退、保持唤醒与定时执行，以及只读 CLI & MCP（含手动 `keep-awake` 与 `countdown`）。
- **Pro — 一次买断（单份 US$19.99 / 1 台 Mac，两份 US$34.99 / 2 台 Mac，含税，7 天试用，14 天退款）：** 音画联合预设与场景自动化、应用/输出 EQ、离线耳机校正与 Audio Unit、2.0 立体声拆分与自动延迟校准、Input Mix / Split Input、屏幕亮度增益、实体控制器（iPhone 遥控、MIDI、Stream Deck、Raycast、快捷指令）与写控制 CLI & MCP。试用结束免费功能继续可用；2.x 免费更新。

Tutti Remote 的 iPhone App 免费下载，遥控 Mac 需要 Mac 端 Tutti Pro。[比较权益与购买 Pro](https://tutti.barrybarrywu.com/zh/#pricing)。

## 比较 Tutti、SoundSource、FineTune 与 BetterDisplay

Tutti Pro 把多设备音频、单应用控制与显示器配置收进统一预设与场景自动化。SoundSource 侧重系统级 Audio Unit 路由，FineTune 提供开源单应用音量与路由，BetterDisplay 侧重虚拟屏幕与自定义分辨率。

| 使用需求 | Tutti | SoundSource 6 | FineTune | BetterDisplay 5 |
|---|---|---|---|---|
| 多设备同播 | 免费（本地、AirPlay 与 HomePod + 声音光晕）；Pro 增 2.0 拆分、自动延迟校准与 ±1 ms 微调 | 输出分组，含 AirPlay | 多设备路由 | 未列出 |
| 单个应用音量、路由与效果 | 音量、Turbo 与应用路由（免费）；EQ、平衡与 Audio Unit（Pro） | 音量、十段 EQ 与路由 | 音量、十段 EQ 与路由 | 未列出 |
| 输出声音处理与音效 | 六段 EQ、离线耳机校正、Audio Unit 含崩溃隔离（Pro） | 耳机均衡器、Audio Unit | AutoEQ 耳机校正 | 未列出 |
| 录音输入混音 | Input Mix（立体声）与 Split Input（4 通道） | 未列出 | 未列出 | 未列出 |
| 显示器控制 | 亮度、显示模式、亮度增益、副屏停用、DDC 软件调暗回退 | 未列出 | 未列出 | 亮度、灵活 HiDPI、虚拟屏幕等 |
| 音画联合预设与场景自动化 | 预设、局部/临时预设与场景自动化（Pro）；保持唤醒与定时执行（免费） | 未列出 | 未列出 | 未列出 |
| 配套 iPhone 遥控 App | Tutti Remote | 未列出 | 未列出 | 未列出 |
| 其他特点 | MIDI、Stream Deck、CLI & MCP（音频、显示器与自动化） | 系统级 Audio Unit 路由 | 开源 | 自定义分辨率、虚拟屏幕、画中画、3D LUT |
| 安装要求 | 无需虚拟音频驱动或系统扩展 | ARK 插件与音频权限 | App 与音频捕获权限 | 安装 App |

「未列出」表示所引官方文档未宣传该工作流，不代表无法实现。本表对照产品文档，不比较性能或真机兼容性；Tutti 的系统与显示器要求仍适用。

Tutti 能力按 2.5 更新；第三方对照沿用 2026 年 9 月 19 日核对结果：[SoundSource 功能](https://rogueamoeba.com/soundsource/)与[安装要求](https://rogueamoeba.com/support/manuals/soundsource/?page=Permissions)、[FineTune](https://github.com/ronitsingh10/FineTune#readme)、[BetterDisplay](https://github.com/waydabber/BetterDisplay#readme)。

## 系统要求与支持

| 系统 / 外设 | 支持能力与前提 |
|---|---|
| **macOS 13+** | 本地多设备音频与设备控制、保持唤醒（MacBook 默认 20% 电量保护）与定时执行、键盘音量键、场景自动化与临时预设（基础触发）、自动延迟校准（需麦克风与麦克风权限，Pro） |
| **macOS 14.4+** | AirPlay 2 与 HomePod（需系统音频录制权限；声音光晕需 audioOS 27.2+）、单应用音量/Turbo/应用路由（免费）、应用效果链、输出处理与 Input Mix / Split Input（Pro） |
| **macOS 15+** | 显示器控制、键盘亮度键、停用硬件控制 (DDC) 与软件调暗回退（视显示器与连接方式）；副屏临时停用（Apple Silicon Mac） |
| **macOS 27.3+** | 键盘音量键与亮度键默认免权限原生接管（更早版本默认完整兼容模式） |
| **外设要求（Pro）** | 兼容 CoreMIDI 的 MIDI 1.0 控制器；Stream Deck 软件 7.1+；iPhone 端 Tutti Remote（iOS 2.1.0+ 支持 AirPlay 与 HomePod 控制） |

**兼容与排障说明：** 硬件兼容、权限、Audio Unit 隔离与 Input Mix 见[故障排除与兼容性](https://tutti.barrybarrywu.com/zh/docs/troubleshooting/)；亮度增益见[显示器指南](https://tutti.barrybarrywu.com/zh/docs/displays/#upscaling)；蓝牙延迟限制见[蓝牙同步说明](https://tutti.barrybarrywu.com/zh/blog/fix-bluetooth-audio-delay-mac/)。

**支持与社区：** [使用文档](https://tutti.barrybarrywu.com/zh/docs/) · [提交问题](https://github.com/BarryBarrywu/tutti/issues) · [support@barrybarrywu.com](mailto:support@barrybarrywu.com) · [Discord](https://tutti.barrybarrywu.com/discord) · [小红书](https://www.xiaohongshu.com/user/profile/64c9b594000000000e0263f1) · [哔哩哔哩](https://space.bilibili.com/217963572) · [YouTube](https://www.youtube.com/channel/UCMQPgVXHALPedLmt_EhVygw) · [X](https://x.com/BarryBarrywu) · [Instagram](https://www.instagram.com/iambarrywu/) · [Threads](https://www.threads.com/@iambarrywu) · [Reddit](https://www.reddit.com/user/BarryBarrywu/) · [Telegram](https://t.me/tuttiapp)

Tutti 为闭源软件，安装包按 [EULA](https://tutti.barrybarrywu.com/terms/) 分发，本仓库用于发布下载、自动更新元数据与问题反馈。显示器亮度引擎基于开源项目 [Crisp](https://github.com/didriksg/Crisp)，感谢 didriksg 与项目贡献者。
