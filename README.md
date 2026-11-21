<div align="center">

<img src="docs/assets/banner.svg" alt="hibernalglow/tap —— 个人 Homebrew tap，收纳官方仓库未收录的小众 macOS GUI 应用" width="100%" />

**简体中文** · [English](README.en.md)

[![brew test-bot](https://github.com/HibernalGlow/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/HibernalGlow/homebrew-tap/actions/workflows/tests.yml)
![macOS](https://img.shields.io/badge/platform-macOS-000000?style=flat-square&logo=apple&logoColor=white)
![Homebrew tap](https://img.shields.io/badge/Homebrew-tap-F9AA15?style=flat-square&logo=homebrew&logoColor=black)
![autobump](https://img.shields.io/badge/autobump-daily_11%3A30_UTC-38bdf8?style=flat-square)

</div>

个人 Homebrew tap：收纳 Homebrew 官方仓库（`homebrew/cask`）没有收录的小众 macOS GUI 应用。

相当于原来 Windows 上自建 Scoop bucket 的 macOS 对应物 —— 上游有 GitHub Release、产物命名稳定，但没人打包的软件，都在这里。

仓库地址：<https://github.com/HibernalGlow/homebrew-tap>

---

## 目录

- [安装 tap](#安装-tap)
- [安装软件](#安装软件)
- [当前收录](#当前收录)
- [签名与公证的三类处置](#签名与公证的三类处置)
- [目录结构](#目录结构)
- [添加新的 cask](#添加新的-cask)
- [更新版本](#更新版本)
- [本地测试](#本地测试)
- [CI 都检查什么](#ci-都检查什么)
- [后续扩展](#后续扩展)
- [已知上游问题](#已知上游问题)
- [逐条注意事项](#逐条注意事项)

---

## 安装 tap

```sh
brew tap hibernalglow/tap
```

> [!NOTE]
> GitHub 上的 owner 是 `HibernalGlow`（含大写），但 Homebrew 会把 tap 名统一转小写，克隆路径也是小写的（`/opt/homebrew/Library/Taps/hibernalglow/homebrew-tap`）。写 `HibernalGlow/tap` 同样能装，只是内部规范形式是 `hibernalglow/tap`。

Homebrew 7 起默认**不加载**第三方 tap 里的 cask/公式，首次 `install` 时会弹出信任提示。想提前授权：

```sh
brew trust hibernalglow/tap
```

## 安装软件

```sh
brew install --cask splayer-next
```

不先 `tap` 也可以直接一步到位：

```sh
brew install --cask hibernalglow/tap/splayer-next
```

写进 `Brewfile`：

```ruby
tap "hibernalglow/tap"
cask "splayer-next"
```

卸载（`--zap` 会一并清掉应用数据）：

```sh
brew uninstall --cask --zap splayer-next
```

## 当前收录

「处置」一列指装完之后还要不要动手，判据见[签名与公证的三类处置](#签名与公证的三类处置)。

### 应用类 cask

| Cask | 版本 | 处置 | 架构 · macOS | 上游 | 说明 |
| --- | --- | :-: | --- | --- | --- |
| [`arcthumb`](#arcthumb) | 0.12.0 | **B** | arm64 / intel 双包 · `:macos` | [HibernalGlow/ArcThumbX](https://github.com/HibernalGlow/ArcThumbX) | 压缩包 / 电子书封面的 Quick Look 缩略图扩展（Rust + Slint），同一个二进制兼作 CLI（`arcthumb --get` / `--regenerate`）。**光装不生效**，还要用 `pluginkit` 注册并启用 |
| [`booruflow`](#booruflow) | 0.13.2+42 | **B** | arm64 / intel 双包 · `:monterey` | [normalllll/BooruFlow](https://github.com/normalllll/BooruFlow) | 跨平台 Booru 客户端与图像下载器（Flutter + Rust）。沙箱应用，ad-hoc 签名首启需清 quarantine，下载的图片保留在用户目录不进 `zap` |
| [`clamless`](#clamless) | 0.1.10 | **B** | 仅 arm64 · `:tahoe` | [TCXM/clamless](https://github.com/TCXM/clamless) | 不盖 lid 就断开 MacBook 内置屏（菜单栏原生 Swift），走 SkyLight / IOMobileFramebuffer 私有 API。上游声明 13+，产物实测 `minos 26.0` —— 这份按真值写，代价是 `brew audit` 的 min_os 那条必然红 |
| [`clipp`](#clipp) | 1.5.0.160 | **C** | 仅 arm64 · `:sonoma` | [martona/clipp](https://github.com/martona/clipp) | 局域网 P2P 剪贴板同步（文本 / 图片），同一个二进制兼作 `clipp copy` / `paste` CLI。上游自己有 tap（`martona/tap`），本 tap 这份补了 `quit` 和寄存器快照的 `zap` 路径 |
| [`ferail`](#ferail) | 0.7.8 | **C** | 仅 arm64 · `:macos` | [jonx/Ferail](https://github.com/jonx/Ferail) | Rust + GPUI 写的原生文件管理器（面向重度用户）。Developer ID + 公证 + hardened runtime 齐；更新器只把 DMG 下到 `~/Downloads`、从不换 bundle → **不设** `auto_updates` |
| [`folia`](#folia) | 0.7.8 | **A** | arm64 / intel 双包 · `:monterey` | [chthollyphile/folia-major](https://github.com/chthollyphile/folia-major) | 本地 / Navidrome 音乐播放器，主打歌词动画（Electron）。**应用内那个「自动更新」别开** |
| [`hibernal`](#hibernal) | 2.0.0 | **B** | universal · `:ventura` | [HibernalGlow/hibernal](https://github.com/HibernalGlow/hibernal) | 从菜单栏或全局快捷键一键触发深度休眠。首次休眠要一次管理员密码装 root helper；`--zap` 会连那个 helper 一起清 |
| [`kanso`](#kanso) | 0.10.6 | **C** | 仅 arm64 · `:ventura` | [iamngoni/kanso](https://github.com/iamngoni/kanso) | 本地优先的 Markdown 笔记应用（Rust + GPUI），wiki 链接 / 反向链接、端到端加密同步、内置本地 API 与 MCP。Developer ID + 公证齐，自带原地更新器；`kanso` 主程序同时就是 CLI，**整个笔记库目录刻意不进 `zap`** |
| [`lume-app`](#lume-app) | 1.2.0 | **A** | universal · `:macos` | [hugomyb/Lume](https://github.com/hugomyb/Lume) | 轻量虚拟机管理器（macOS / Linux 客户机）。用户的 VM 镜像刻意**不进** `zap` |
| [`maaend`](#maaend) | 2.30.1 | **A** | arm64 / intel 双包 · `:ventura` | [MaaEnd/MaaEnd](https://github.com/MaaEnd/MaaEnd) | 「明日方舟：终末地」视觉 AI 自动化助手（Tauri + MaaFramework）。**上游产物连自己的资源封套都对不上**（模板图文件名 NFC / NFD 不一致）；数据落在框架共享的 `Application Support/MXU/`，`zap` 只能按文件名挑 |
| [`mectrics`](#mectrics) | 1.8.0 | **C** | universal · `:sequoia` | [farukkamcici/mectrics](https://github.com/farukkamcici/mectrics) | 菜单栏系统监控（CPU / 内存 / 网络 / 磁盘 / GPU / 温度 / 风扇），带一个独立的只读 CLI。本仓第一个「签名、公证、Sparkle 三样都齐」的 cask |
| [`menu-bar-dock`](#menu-bar-dock) | 4.7.9 | **—** | 单包 · `:macos` | [EthanSK/Menu-Bar-Dock](https://github.com/EthanSK/Menu-Bar-Dock) | 菜单栏版 Dock。带完整 Sparkle 2 且自动检查开着 → 设了 `auto_updates`。签名尚未逐项复核 |
| [`micyou`](#micyou) | 2.0.3 | **A** | 仅 arm64 · `:macos` | [LanRhyme/MicYou](https://github.com/LanRhyme/MicYou) | 把安卓设备变成电脑麦克风（Tauri 2），另带 `micyou-cli` / `micyou-tui`；还需要一个虚拟音频设备 |
| [`my-window-pip`](#my-window-pip) | 0.1.7 | **B** | universal · `:sonoma` | [ljzxzxl/my-window-pip](https://github.com/ljzxzxl/my-window-pip) | 任意窗口 / 屏幕区域画中画置顶浮窗（ScreenCaptureKit，CPU 近零），必需「屏幕录制」权限。自签证书、未经 Apple 公证 |
| [`netcatty`](#netcatty) | 1.1.83 | **C** | arm64 / intel 双包 · `:monterey` | [binaricat/Netcatty](https://github.com/binaricat/Netcatty) | SSH / SFTP / 终端工作台，支持分屏与 Telnet / Mosh。签名与公证正常，装完即用 |
| [`nigate`](#nigate) | 1.6.4 | **B** | 仅 arm64 · `:sonoma` | [hoochanlon/Free-NTFS-for-Mac](https://github.com/hoochanlon/Free-NTFS-for-Mac) | NTFS 读写挂载管理器（Swift 重写版）。签名已自洽、首启只需清 quarantine；「一键装依赖」仍会用管理员权限装 macFUSE / ntfs-3g，且**默认把 sudo 密码存进钥匙串**，动手前先读注意事项 |
| [`opennow`](#opennow) | 1.0.1 | **C** | 仅 arm64 · `:ventura` | [OpenCloudGaming/OpenNOW](https://github.com/OpenCloudGaming/OpenNOW) | 开源 GeForce NOW 客户端（Qt 6 + 自研 Rust 串流核心）。Developer ID + 公证 + hardened runtime 三样齐；带自己的原地更新器 → 设了 `auto_updates` |
| [`pelmet`](#pelmet) | 0.8.1 | **C** | 仅 arm64 · `:ventura` | [ismatBabirli/pelmet](https://github.com/ismatBabirli/pelmet) | 菜单栏整理器，把被刘海吞掉的图标收进 Shelf。上游自己有 tap（`ismatBabirli/pelmet`），收我们这份的意义是那几处实测差异 |
| [`pilinara`](#pilinara) | 2.2.0+6231 | **B** | universal · `:monterey` | [Starfallan/PiliNara](https://github.com/Starfallan/PiliNara) | 基于 PiliPlus 魔改的 B 站第三方客户端（Flutter + FlutterMPV），全平台发版，这里收 universal DMG。上游 tag 不规则（`.1` / `-Mydeimos` 后缀），版本跟资产名走、livecheck 从 GitHub API 的 macOS 资产名提取。沙箱应用，bundle id 还是 Flutter 占位 `com.example.pilinara`；ad-hoc 签名首启需清 quarantine，离线视频刻意不进 `zap` |
| [`pipixiv`](#pipixiv) | 2.6.1 | **B** | 仅 arm64 · `:monterey` | [darriousliu/PiPixiv](https://github.com/darriousliu/PiPixiv) | Compose Multiplatform 写的第三方 Pixiv 客户端，支持国内直连，全平台发版，这里收 arm64 DMG。ad-hoc 签名、无 Developer ID、未公证，首启前清 quarantine；设置与数据库都在 `~/Library/Application Support/PiPixiv` |
| [`pixelgram`](#pixelgram) | 0.54.2 | **B** | 仅 arm64 · `:macos` | [JettaXP/pixelGram](https://github.com/JettaXP/pixelGram) | Kotlin + Compose Multiplatform 写的 Telegram 桌面客户端（TDLib / TDLight），Material 3 Expressive。上游声明仅 Apple Silicon；ad-hoc 签名，首启前清 quarantine；更新器只把 DMG 给你手动拖入 Applications，不设 `auto_updates` |
| [`quiet-md`](#quiet-md) | 0.1.10 | **C** | arm64 / intel 双包 · `:ventura` | [s1dashu/quiet-md](https://github.com/s1dashu/quiet-md) | 本地优先的原生笔记 / 富文本编辑器（Rust + GPUI，Feishu DocxXML）。Developer ID + 公证齐，自带 minisign 验签的原地更新器；**ZIP 里混了 `._*` AppleDouble**，只有走 `ditto` 解压签名才自洽；笔记库整个 `~/Documents/Quiet.md` 刻意不进 `zap` |
| [`rawviewer`](#rawviewer) | 0.1.1 | **B** | universal · `:monterey` | [stmtc233/RawViewer](https://github.com/stmtc233/RawViewer) | RAW 照片浏览器（Flutter + LibRaw）。沙箱应用且 bundle id 还是 Flutter 占位 `com.example.rawviewer` |
| [`reinplayer`](#reinplayer) | 1.1.0 | **B** | universal · `:macos` | [Ahurein/rein_player](https://github.com/Ahurein/rein_player) | 跨平台影音播放器（Flutter + mpv / media_kit）。上游 ad-hoc 签名，bundle id 仍是占位 `com.example.reinPlayer` |
| [`splayer-next`](#splayer-next) | 1.1.0 | **A** | arm64 / intel 双包 · `:monterey` | [SPlayer-Dev/SPlayer-Next](https://github.com/SPlayer-Dev/SPlayer-Next) | 跨平台桌面音乐播放器（Electron + Rust） |
| [`status-trio`](#status-trio) | 1.3.1 | **B** | universal · `:sequoia` | [lingyired/status-trio](https://github.com/lingyired/status-trio) | 把 Wi-Fi / 电池 / 音量合成一个菜单栏（或程序坞）图标的原生 Swift 应用。本 tap 第一个设 `auto_updates` 的 cask |
| [`tomato`](#tomato) | 2.0.1 | **B** | 仅 arm64 · `:macos` | [nsh07/Tomato](https://github.com/nsh07/Tomato) | 极简数据向番茄钟（Compose Multiplatform），带工作 / 学习时长统计。上游只发 arm64 DMG；ad-hoc 签名，首启前清 quarantine |
| [`ztools`](#ztools) | 3.2.0 | **C** | arm64 / intel 双包 · `:monterey` | [ZToolsCenter/ZTools](https://github.com/ZToolsCenter/ZTools) | 应用启动器 + 插件平台（类 uTools，Electron 41）。全局快捷键要单独授「辅助功能」权限；数据目录被重定向到 `~/.ztools` |

### 字体类 cask

| Cask | 版本 | 上游 | 说明 |
| --- | --- | --- | --- |
| [`font-lxgw-wenkai-screen`](#字体类-cask) | 1.522 | [lxgw/LxgwWenKai-Screen](https://github.com/lxgw/LxgwWenKai-Screen) | 霞鹜文楷屏幕阅读版，半陆标字形，Roboto 打底补字 |
| [`font-lxgw-wenkai-gb-screen`](#字体类-cask) | 1.522 | 同上 | 屏幕阅读版 GB 版，**陆标（简体）字形 —— 简体用户装这个** |
| [`font-lxgw-wenkai-mono-screen`](#字体类-cask) | 1.522 | 同上 | 等宽屏幕阅读版，Inconsolata 打底补字 |
| [`font-lxgw-wenkai-mono-gb-screen`](#字体类-cask) | 1.522 | 同上 | 等宽屏幕阅读版 GB 版 |

> [!NOTE]
> 屏幕阅读版与主版「霞鹜文楷」的区别：字重由 Medium 改为 Regular 并调整度量数据，PC / 手机屏幕上更清晰。上游只提供裸 `.ttf`（没有压缩包），所以 4 个变体各自一个 cask —— 一个 cask 只能带一组 `url` / `sha256`。只想要其中一个的话装对应的即可。

> [!IMPORTANT]
> 上面两张表**没有自动化**：新增 cask 时除了往 `Casks/` 放文件，还要手动补一行。CI 与 autobump 会自己覆盖新 cask（它们遍历 `Casks/**/*.rb`），表不会。

## 签名与公证的三类处置

<img src="docs/assets/signature-triage.svg" alt="签名分流流程图：Gate 1 是 codesign --verify --deep --strict，退非 0 走处置 A 启动前重签名；退 0 再看 Gate 2 的 spctl -a -vvv 里有没有 source=Notarized Developer ID，没有走处置 B 清 quarantine，有则处置 C 装完即用" width="100%" />

| 处置 | 判据 | 要做什么 | 收录 |
| :-: | --- | --- | --- |
| **A** | `codesign --verify --deep --strict` **退非 0** | **启动前**重签名 + 清 quarantine，见[已知上游问题](#签名不一致时要先重签名) | `micyou` `splayer-next` `lume-app` `folia` `maaend` |
| **B** | 上一条退 0，但 `spctl -a -vvv` 里**没有** `source=Notarized Developer ID` | 首启清 quarantine，或右键 → 打开一次 | `reinplayer` `arcthumb` `rawviewer` `my-window-pip` `status-trio` `clamless` `hibernal` `nigate` `tomato` `pixelgram` `pilinara` `pipixiv` `booruflow` |
| **C** | 上一条退 0，且出现 `source=Notarized Developer ID` | 什么都不用做 | `netcatty` `ztools` `clipp` `pelmet` `mectrics` `opennow` `ferail` `kanso` `quiet-md` |
| — | 尚未按这两个命令复核 | 见该 cask 那条注意事项 | `menu-bar-dock` |

> [!WARNING]
> **别拿本机的 `spctl -a` 当公证证据。** 这台机器 `spctl --status` 是 `assessments disabled`，所以任何包都会回 `accepted`。判断顺序只能是：先 `codesign -dvvv` 读 `Authority` / `TeamIdentifier`，再看 `spctl -a -vvv` 有没有 `source=Notarized Developer ID`；只有后者出现才谈得上公证，`netcatty` / `ztools` 那份 `accepted` 才是真证据。

A 与 B 的区别只在于「能不能启动」：A 的包体与签名声明自相矛盾，macOS 直接判「已损坏」；B 的签名自洽，只是没有 Developer ID，被 Gatekeeper 拦在「无法验证的开发者」。而**这个差别在本机验不出来**（Gatekeeper 评估关着），所以别拿本机的成功当「公证过」的结论。

## 目录结构

```
.
├── Casks/
│   ├── a/
│   │   └── arcthumb.rb
│   ├── b/
│   │   └── booruflow.rb
│   ├── c/
│   │   ├── clamless.rb
│   │   └── clipp.rb
│   ├── f/
│   │   ├── ferail.rb
│   │   ├── folia.rb
│   │   └── font-lxgw-wenkai-*.rb   # 4 个字体变体各一个 cask
│   ├── h/
│   │   └── hibernal.rb
│   ├── k/
│   │   └── kanso.rb
│   ├── l/
│   │   └── lume-app.rb
│   ├── m/
│   │   ├── maaend.rb
│   │   ├── mectrics.rb
│   │   ├── menu-bar-dock.rb
│   │   ├── micyou.rb
│   │   └── my-window-pip.rb
│   ├── n/
│   │   ├── netcatty.rb
│   │   └── nigate.rb
│   ├── o/
│   │   └── opennow.rb
│   ├── p/
│   │   ├── pelmet.rb
│   │   ├── pilinara.rb
│   │   ├── pipixiv.rb
│   │   └── pixelgram.rb
│   ├── q/
│   │   └── quiet-md.rb
│   ├── r/
│   │   ├── rawviewer.rb
│   │   └── reinplayer.rb
│   ├── s/
│   │   ├── splayer-next.rb
│   │   └── status-trio.rb
│   ├── t/
│   │   └── tomato.rb
│   └── z/
│       └── ztools.rb           # 按 token 首字母分子目录（对齐 homebrew/cask 布局）
├── Formula/                    # 目前为空，保留占位
├── docs/
│   └── assets/                 # README 用的两张静态 SVG（无动画、不引外部字体）
├── .github/
│   ├── dependabot.yml          # 每周自动更新 workflow 里的 action 版本
│   └── workflows/
│       ├── tests.yml           # push / PR 触发：测试 + 校验
│       └── autobump.yml        # 每天检查上游 Release，开升级 PR
├── README.md                   # 简体中文
└── README.en.md                # English
```

`Casks/<首字母>/<name>.rb` 与扁平的 `Casks/<name>.rb` 都能被 Homebrew 识别（内部按 `Casks/**/*.rb` 递归匹配）。这里跟随官方仓库用首字母分目录，cask 多了以后不会挤在一个平面里。

## 添加新的 cask

> [!IMPORTANT]
> **前提**：上游必须提供稳定的 GitHub Release，而且产物文件名里带版本号。
> 只有满足这一点，`livecheck` + autobump 才能自动工作。如果上游只有 rolling tag（如 `latest`）或产物名不带版本号，见下文[无法自动检测时的维护方案](#无法自动检测时的维护方案)。

```sh
cd ~/Projects/homebrew-tap

# 1) 查上游最新 release 的 tag 与产物名
gh release view --repo <owner>/<repo> --json tagName,assets

# 2) 下载产物算真实 sha256（version / sha256 必须是真实值，不能猜）
gh release download <tag> --repo <owner>/<repo> --pattern '*.dmg' --dir /tmp/casksha
shasum -a 256 /tmp/casksha/*.dmg

# 3) 新建 cask 文件
$EDITOR Casks/<首字母>/<name>.rb
```

骨架参考 `Casks/s/splayer-next.rb`（双架构应用）与 `Casks/m/micyou.rb`（单架构 + 附带 CLI + caveats）。要点：

- 顺序遵循 Cask Style Guide：`arch` → `version` → `sha256` → `url` → `name` → `desc` → `homepage` → `livecheck` → `depends_on` → `app` → `zap`
- 上游产物有架构区分时，用 `arch arm: "arm64", intel: "x64"` 重定义 `arch`，再在 URL 里插值，避免写 `on_arm` / `on_intel` 两份
- 上游只发**单一架构**时，直接 `depends_on arch: :arm64`（或 `:x86_64`），URL 里写死该架构即可
- `depends_on macos:` **别照抄 `Info.plist` 的 `LSMinimumSystemVersion`** —— Tauri / Electron 常统一写 `10.13`，不代表真实下限。以二进制为准：`otool -l <exe> | grep -A5 LC_BUILD_VERSION` 里的 `minos`（例：MicYou 的 plist 写 10.13，实际 `minos 11.0`）。但**低于 Homebrew 自身支持下限的版本号写了也白写**：`depends_on macos: :catalina` / `:big_sur` 会被 `Homebrew/OSDependsOn` 判 redundant minimum、`brew style` 直接红，这种就改写成 `depends_on :macos`（`micyou` 是这样；`nigate` 1.4.5 也是，但 1.6.4 起二进制 `minos 14.0`，已改回 `depends_on macos: :sonoma`；别为了凑一个版本号去写更低的系统支持）
- `desc` 不重复包名、结尾不加句号、不超过 80 字符，**也不要出现平台名**（写了 `macOS` 会被 `Cask/Desc` 判 `Description shouldn't contain the platform`）
- **不要写 `verified:`** —— Homebrew 已废弃该参数，写了会持续报 deprecation 警告
- **签名判定按[上面那两个命令](#签名与公证的三类处置)走，别只看 `spctl -a`**：本机 Gatekeeper 评估是关着的（`spctl --status` → `assessments disabled`），任何包都回 `accepted`。要读 `codesign -dvvv` 的 `Authority` / `TeamIdentifier`，并在 `spctl -a -vvv` 里确认出现 `source=Notarized Developer ID`。分四类：签名自洽 + 公证（处置 C）、自洽但没有 Developer ID（ad-hoc 或自签证书，quarantine + 无 Developer ID → 首启被拦，给清 quarantine 的 Caveats，处置 B）、声明有资源却没有 `_CodeSignature`（判「已损坏」，必须重签，处置 A）、以及**封套在但内容对不上**（`maaend`：`_CodeSignature` 齐、可 `--verify --deep --strict` 照样红，成因见[下文](#maaend-的另一种封套成因)）。后两类的判定门是同一条命令，所以修复手段也一样；第一类与第三类的区别只在于「能不能启动」在这台机器上验不出来，别拿本机的成功当公证过的结论
- `zap trash:` 只列应用自己产生的数据；用户的下载内容 / 音乐库不要列入（`--zap` 会真删）
- **`zap` 要「启动 + 退出」之后才算验过**：`Caches/<bundle id>`、`HTTPStorages/<bundle id>` 这类常常是**退出时**才建的（my-window-pip 就是启动时看不见、退出后才出现）；反过来，被重定向走的 profile 会让某些标准路径**永远不出现**（ztools 把 Electron 的 userData 挪到 `~/.ztools`，于是 `~/Library/Caches/ZTools` 不存在）。目录名也别说成 bundle id 的定值：有的用显示名，有的用自定义短名。验完把「实测存在」和「按上游声明保留」两类在注释里分开写
- **装上不等于生效的那类（扩展 / 驱动）只写 Caveats**：需要 `pluginkit -a` / `-e use`、`systemextensionsctl` 之类激活的 cask，把命令原样放进 Caveats 并给出「谁在供这个功能」的查法（`arcthumb` 的实测教训：旧路径的注册会盖住新装的这份），不要为了省事改成 `postflight`
- **先判沙箱再写 `zap`**：`codesign -d --entitlements :- <app>` 里有 `com.apple.security.app-sandbox` 的话，`~/Library/...` 全部要换成 `~/Library/Containers/<bundle id>/Data/Library/...` 前缀。沙箱应用常常把用户内容也放进容器里的 `Documents`（Flutter + `path_provider` 就是这样），这时**不要整容器列入**，只列可再生项，把「连书库一起清」留成 Caveats 里给用户的命令
- **sha256 尽量找第二来源**：上游若随包发校验文件（`SHA256SUMS.txt`、`<artifact>.sha256`），拿它对一遍再写进 cask，别只靠自己下载算一次 —— 那是单一来源，撞上上游原地重传就无声了。**上游不发的也没关系：GitHub 自己为每个 asset 存了 sha256**，`gh api repos/<owner>/<repo>/releases/latest --jq '.assets[] | .name + " " + (.digest // "no-digest")'` 直接给（值带 `sha256:` 前缀；clipp / rawviewer 实测对得上）。注意它只证明「这个 URL 拿到的字节就是 GitHub 上挂的那个 asset」，不能替上游发布环节背书；两处都拿不到的就照实说明只有一个来源
- app 里若还打包了 CLI / TUI 可执行文件，用 `binary "#{appdir}/X.app/Contents/MacOS/x-cli", target: "x-cli"` 暴露出来

### 字体类 cask（`font-` token）

- **必须写 `desc`。** 官方 `homebrew/cask` 里的 font cask 大多没有 `desc`，但那是硬编码的特例：audit 的豁免条件是 `cask.tap == "homebrew/cask"`，第三方 tap 缺 `desc` 会直接报 `Cask should have a description`
- 上游只给裸 `.ttf`（没有压缩包）时，**一个变体一个 cask** —— 一个 cask 只能带一组 `url` / `sha256`。`font` stanza 写 staged 根目录下的文件名，如 `font "LXGWWenKaiScreen.ttf"`
- 上游给压缩包时，一个 cask 可以列多个 `font`（参考官方 `font-lxgw-wenkai` 一次装 6 个字重）
- `name` 写两行（英文 + 中文），`livecheck` 用 `url :url` + `strategy :github_latest`，结尾加 `# No zap stanza required`

### `caveats`

块必须**产出字符串**。最稳、也最推荐的是让 heredoc 作为块的返回值：

```ruby
caveats do
  <<~EOS
    MicYou needs a virtual audio device to expose the phone audio as a
    system input:

      brew install --cask blackhole-2ch
  EOS
end
```

`puts` 也可以用 —— Homebrew 覆写掉了 `Cask::DSL::Caveats#puts`，参数会被收进自定义 caveats（实测有效）。但要注意 **`eval_caveats` 取的是块最后一条表达式的返回值**：如果块以 `if` / 赋值 / 返回 nil 的调用收尾，Caveats 段会静默变空，而 `brew style` 查不出来。所以要么以 heredoc 收尾，要么全文用 `puts`。

`appdir` / `token` / `version` 在 caveats 里可用（`Cask::DSL::Base` 把这些委托给了 cask），可以直接写 `"#{appdir}/X.app"`。

### 不要用 install steps 给上游「打补丁」

Homebrew 7 的 `postflight_steps` 能在安装后跑命令（官方有 cask 在用，如 `pd`、`vcam`），但**这个 tap 里禁用**。原因是一次实测：

- 这些步骤跑在 Homebrew 自己的 `sandbox-exec` 里。当 brew 本身处在另一个沙箱中（IDE 内置终端、脚本运行器、CI 封装等），内层沙箱起不来，报 `sandbox-exec: sandbox_apply: Operation not permitted`，进程 exit 71。
- **`must_succeed: false` 挡不住** —— 沙箱启动失败时整个安装照样中止，而且 Homebrew 会把刚解包出来的 app 删掉（`==> Removing App` → `Purging files`）。也就是说"自动修复失败"的结果是**应用直接消失**，比不写这段更糟。
- 用户没有逃生舱：`HOMEBREW_NO_SANDBOX_CASK` 在 Homebrew 7 里已标记 `odisabled`。
- CI 也验证不了：runner 是 `macos-26`，本机是 macOS 27，`sandbox-exec` 行为不一致，CI 绿灯不代表本机可用。

结论：上游产物缺陷一律写成 `caveats` 命令，由使用者在自己的终端执行一次 —— 可验证、失败无害、不会删掉 app。

## 更新版本

### 自动（日常走这条）

`.github/workflows/autobump.yml` 每天 11:30 UTC 跑一次 `brew bump --casks --open-pr`：

1. 用 `livecheck` 逐个比对上游 GitHub Release
2. 对落后的 cask 自动算新版本 + 新 sha256，写好文件
3. **开一个 Pull Request，仅此而已**

不会自动合并、不会自动打 tag、不会自动发版 —— 需要人工看完 diff 再点 merge。想立刻检查也可以手动触发：

```sh
gh workflow run "brew bump"
```

> [!NOTE]
> 注意：用默认 `GITHUB_TOKEN` 开的 PR 不会再触发 workflow（GitHub 会屏蔽由该 token 产生的事件），所以升级 PR 上看不到 CI 状态。要拿到 CI 状态，把 `autobump.yml` 里的 `HOMEBREW_GITHUB_API_TOKEN` 换成一个 fine-grained PAT（`contents: write` + `pull-requests: write`）。不换也能用，只是需要人工肉眼核对版本号与 checksum。

### 手动

```sh
cd ~/Projects/homebrew-tap
# 改 version + 重新算两个架构的 sha256，然后：
brew style Casks/s/splayer-next.rb
git commit -am "splayer-next 1.2.0" && git push
```

## 本地测试

```sh
cd ~/Projects/homebrew-tap
```

**语法 / 格式 / 风格**（这些直接吃文件路径，不用先 tap）：

```sh
ruby -c Casks/s/splayer-next.rb
brew style Casks/s/splayer-next.rb
```

**完整校验**（`audit` / `livecheck` / `install` 都要求 cask 在 tap 里，裸路径会被拒绝：`Error: Homebrew requires casks to be in a tap`）：

```sh
# 让本地 tap 的克隆同步到最新提交
git -C "$(brew --repo hibernalglow/tap)" pull

brew audit --strict --online --tap=hibernalglow/tap
brew livecheck --cask --tap=hibernalglow/tap

brew install --cask --dry-run hibernalglow/tap/splayer-next   # 预演
brew install --cask hibernalglow/tap/splayer-next             # 真装
```

> [!WARNING]
> 三条实测过的坑。一是 `brew audit <文件路径>` 被直接禁掉（`Error: Calling brew audit [path ...] is disabled! Use brew audit [name ...] instead.`），只能给 cask 名 —— 所以「裸路径就能跑 audit」是不成立的，文件得先落到 tap 克隆里。二是 `brew audit --tap=hibernalglow/tap <name>` 带着 `--tap` 时会**把整个 tap 都审一遍**（实测为了验一个 cask 去下了 `folia` 的 172 MB 包），只想验一个就别加 `--tap`。三是 `brew audit … | tail -6` 之后的 `$?` 是 `tail` 的退出码，得重定向到日志文件或靠 `PIPESTATUS` 才拿得到 brew 的真实结果 —— 「拿管道后的退出码证明一条断言绿了」这种错法实测会骗人（本机 `api.github.com` 还会偶发 `curl (35) SSL_ERROR_SYSCALL`，报成 `exception while auditing`，加 `https_proxy` 重跑就好）。

**大产物反复下不完时，可以直接喂 Homebrew 的下载缓存**（`folia` 的 172 MB 包今天被 GitHub 掐断三次：`curl` 报 exit 18，`brew install` 两次 `Download failed`）。文件名规则是 `$(brew --cache)/downloads/<sha256(URL)>--<产物名>` —— 注意是 **`downloads/` 子目录**，放 cache 根目录 Homebrew 不认（会当没缓存、继续重下）：

```sh
U=https://…/Folia-0.7.7-arm64.dmg
K=$(printf '%s' "$U" | shasum -a 256 | cut -d' ' -f1)
curl -sSL -C - --retry 8 --retry-all-errors -o /tmp/x.dmg "$U"   # 断点续传先把包拿全
mkdir -p "$(brew --cache)/downloads"
cp /tmp/x.dmg "$(brew --cache)/downloads/${K}--Folia-0.7.7-arm64.dmg"
brew install --cask hibernalglow/tap/folia                       # 仍然会按 cask 的 sha256 校验
```

拿全文件后先跟 GitHub 的 asset digest 对一次再放进去，别拿一个没校验过的半截文件污染缓存。

想让 tap 暂时指向开发目录、省掉 push → pull 的往返：

```sh
brew untap hibernalglow/tap
brew tap hibernalglow/tap ~/Projects/homebrew-tap
```

但 `brew tap <name> <path>` 依然是 **git clone 而非软链** —— 未提交的改动 tap 看不到，必须先 `git commit`。反过来，如果你在开发目录改写过后历史（`--amend` / `rebase`），要用 `git -C "$(brew --repo hibernalglow/tap)" reset --hard origin/main` 把克隆拉回来，否则 `git pull` 会因分叉而失败、brew 继续读旧代码（这点很坑：cask 明明改了却毫无效果）。调试完记得换回 `brew tap hibernalglow/tap`，从 GitHub 克隆，与真实用户视角一致。

换回 GitHub 时**不能直接 `brew untap`**：只要这个 tap 里还有已安装的 cask，Homebrew 会拒绝解绑 —— `Error: Refusing to untap hibernalglow/tap because it contains the following installed casks: hibernalglow/tap/splayer-next`。要么先 `brew uninstall --cask splayer-next`，要么直接改克隆的远端：

```sh
T="$(brew --repo hibernalglow/tap)"
git -C "$T" remote set-url origin https://github.com/HibernalGlow/homebrew-tap.git
git -C "$T" fetch origin && git -C "$T" reset --hard origin/main
```

**CI 本地等价物**：

```sh
brew test-bot --only-cleanup-before
brew test-bot --only-setup
brew test-bot --only-tap-syntax
```

> [!NOTE]
> 本地 `brew audit` 需要可用的 Command Line Tools。本机 CLT 26.6 对 macOS 27.0 偏旧时，`brew audit` 会直接以 `Your Command Line Tools are too outdated` 退出（连官方 cask 也一样），此时 `brew style` / `ruby -c` / `install` 仍然正常。**CI 不受影响** —— 同一份 cask 在 `macos-26` runner 上 `brew audit --strict --online` 是通过的。要修本机：`sudo rm -rf /Library/Developer/CommandLineTools && xcode-select --install`。

## CI 都检查什么

`tests.yml` 分三个 job，全部在 `macos-26` 上跑（cask 是 macOS 专属产物）：

| Job | 内容 |
| --- | --- |
| `tap-syntax` | 官方 `brew test-bot`：`--only-cleanup-before` → `--only-setup` → `--only-tap-syntax` |
| `cask-checks` | `ruby -c` 全量语法检查 → `brew style <tap>` → `brew audit --strict --online --tap=<tap>` |
| `install` | `brew trust --tap`，然后逐个 cask 真实 `install` + `uninstall --zap` |

为什么不能只靠 `test-bot`：`brew test-bot` 是围绕 formula 设计的，没有 cask 步骤；`--only-tap-syntax` 里的 audit **不带** `--strict` / `--online`。cask 的格式、URL 可达性、checksum 格式、`depends_on macos` 这些，实际是靠 `cask-checks` 那个 job 兜住的。

## 后续扩展

新增 MImage 之类的独立 macOS GUI 应用，直接往 `Casks/` 里放文件即可，CI 与 autobump 会自动覆盖 —— 两个 workflow 都是遍历 `Casks/**/*.rb`，不维护软件清单，所以**不需要改任何 workflow**（但[当前收录](#当前收录)那两张表要手动补一行）。

约定：

- **不引入额外依赖**：只用 Homebrew 自带的 `brew style` / `audit` / `livecheck` / `bump` + 官方 `Homebrew/actions/*`，不写自定义脚本、不加第三方 action
- **上游产物缺陷用 `caveats` 写清楚，不用 install steps 自动改**：失败会连应用一起删掉，理由见[上文](#不要用-install-steps-给上游打补丁)
- **版本信息单一来源**：版本号只写在 cask 的 `version` 里，靠 `livecheck` 从上游推导，不额外维护 manifest
- **上游必须可自动检测**：否则见[下文](#无法自动检测时的维护方案)
- formula（CLI 工具）目前不需要；真要加，把 `brew tap-new` 生成的 `publish.yml`（`brew pr-pull`，给 bottle 用）从模板取回来即可 —— 现在没有 formula，那个 workflow 永远跑不起来，所以没放进来

### 无法自动检测时的维护方案

如果某个上游不满足「稳定 Release + 产物名带版本号」，autobump 会拿不到新版本（输出 `Latest livecheck version: unable to get versions`）。按顺序处理：

**1. 优先补 livecheck。** 多数情况是 Release 命名不规律，写个 `livecheck` block 指定 `regex` / `strategy` 就能救回来：

```ruby
livecheck do
  url :url
  regex(/SPlayer-Next[._-]v?(\d+(?:\.\d+)+)/i)
  strategy :github_releases
end
```

`:github_releases` 会遍历所有 release 而不是只看 `/releases/latest`，适合上游把稳定版标成 prerelease 的情况。

**2. 退化为手动更新。** `version :latest` 的 rolling 包只能这样：按上文[更新版本 → 手动](#手动)流程走一遍，每季度检查一次。

**3. 换渠道。** 既不满足又需要频繁更新的，考虑不做成 cask，改用上游自己的安装方式，别给 tap 引入长期手工负担。

> [!NOTE]
> 注意：`brew style <tap>` 会用 rubocop-md 把 README 里的 Ruby 代码块也一起检查，所以文档中的 Ruby 片段同样要保持缩进与风格正确，否则 CI 会红。


```text
Version '8.0.16+334' differs from '8.0.16' retrieved by livecheck.
```

URL 又必须带后缀才拼得出产物，所以别把 `version` 缩成 `8.0.16`（那样 autobump 会把 URL 拼坏）。给 livecheck 自己那条正则，把整段 tag 抓回来：

```ruby
livecheck do
  url :url
  regex(/v(\d+(?:\.\d+)+\+\d+)/)
  strategy :github_latest
end
```

改完要两头验：`brew livecheck --cask <name>` 在版本号正确时报等值（`8.0.16+334 ==> 8.0.16+334`），把 `version` 临时改成上一个发布（`8.0.15+333`）时要报出升级（`==> 8.0.16+334`）—— 只验前者不够，等值可能只是「两边都被截断成同一个数」。`Version` 认 `+` 为修订号，所以 `8.0.16+333 < 8.0.16+334` 的比较是对的。

## 已知上游问题

### 签名不一致时要先重签名

`micyou` / `splayer-next` / `lume-app` / `folia` 带的是**同一类上游打包缺陷**：可执行文件是链接期 ad-hoc 签名（`codesign -dv` 显示 `Signature=adhoc` + `flags=0x2(adhoc,linker-signed)`），签名声明了「有密封资源」，但 `.app` 包体从未生成 `Contents/_CodeSignature`。macOS 读到这个自相矛盾就判定为损坏：

```text
"SPlayer-Next.app" is damaged and can't be opened.
```

`codesign -v` 的原文是 `code has no resources but signature indicates they must be present`。`nigate` 1.4.5 原属这一族（还多一个 hardened runtime 位 `0x20002`），但 1.6.4 换成原生 Swift 后包里已有 `Contents/_CodeSignature`、`--verify --deep --strict` 退 0，改归[处置 B](#签名与公证的三类处置)：只剩清 quarantine，不要再重签名。

修复（**首次启动前**执行；把路径换成对应应用）：

```sh
codesign --force --deep --sign - /Applications/SPlayer-Next.app
xattr -dr com.apple.quarantine /Applications/SPlayer-Next.app
```

要点：

- **必须在启动之前修。** 带着坏签名去打开，macOS 会把 app 直接丢进废纸篓 —— 这就是「打开报损坏、然后应用不见了」的原因。真丢了就重新 `brew install` 再修一遍。
- **真正起作用的是重签名。** 实测已重签的副本即使保留 `com.apple.quarantine` 也能正常启动；清 quarantine 只是把 Gatekeeper 的提示一并消掉，属于顺手做的事。
- **每次升级都要重做。** Homebrew 原样解包上游产物，修复不会被保留：`brew upgrade --cask splayer-next` 之后要再执行一次 —— 所以下面给了个自动化的办法。
- **但不放进 cask 的 install steps**，理由见[上文](#不要用-install-steps-给上游打补丁)：那个方案失败时会把刚装好的应用一起删掉。
- 根治要上游改打包流程（Tauri / electron-builder 默认只签二进制、不打资源封套），可以去上游开 issue。

`brew info --cask <name>` 的 Caveats 段里也会打出来这两条命令。

#### 自动修复（推荐）

修复必须在**启动之前**完成（带坏签名被打开时 macOS 会直接把 app 丢进废纸篓），所以让系统在 app 变化时自动跑一遍「检测 → 修复」。用 LaunchAgent 监听 app 包，脚本独立于 Homebrew，最坏情况也只是它自己失败，不会影响安装。

`~/Library/Application Support/cask-sign-repair/repair.sh` —— 检测靠 `codesign --verify --deep --strict` 的退出码（修复过的包通过、上游坏产物失败），通过就什么都不做，因此可以无脑重复执行：

```sh
for app in "$@"; do
  /usr/bin/codesign --verify --deep --strict "$app" >/dev/null 2>&1 && continue
  /usr/bin/codesign --force --deep --sign - "$app"
  /usr/bin/xattr -dr com.apple.quarantine "$app"
done
```

`~/Library/LaunchAgents/com.hibernalglow.cask-sign-repair.plist` 的关键字段：

```xml
<key>RunAtLoad</key><true/>
<key>WatchPaths</key>
<array>
  <string>/Applications/SPlayer-Next.app</string>
  <string>/Applications/MicYou.app</string>
  <string>/Applications/Lume.app</string>
  <string>/Applications/Folia.app</string>
</array>
<key>StartInterval</key><integer>21600</integer>
```

`brew upgrade --cask` 会删除并重建 `.app` 目录，`WatchPaths` 因此触发；`StartInterval` 是 6 小时兜底，防止路径短暂不存在时监听被摘掉。

```sh
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.hibernalglow.cask-sign-repair.plist
launchctl print gui/$(id -u)/com.hibernalglow.cask-sign-repair    # 查看状态
sh ~/Library/Application\ Support/cask-sign-repair/repair.sh      # 手动跑一次
launchctl bootout gui/$(id -u)/com.hibernalglow.cask-sign-repair  # 卸载
```

日志写在 `~/Library/Logs/cask-sign-repair.log`。**新增带同类缺陷的 cask 时**，要把它对应的 `.app` 路径同时加进 `WatchPaths` 和脚本的 `DEFAULT_APPS` —— 两处都是硬编码的固定列表，不做全 `/Applications` 扫描（那样每次要 `--deep` 校验几十个大应用，太慢，而且会去动本 tap 之外的签名）。

### maaend 的另一种封套成因

`maaend` 与上面那五个**不是同一种坏**，但撞的是同一道判定门。它的 `Contents/_CodeSignature/CodeResources` 是存在的，问题出在**一个模板图在两个地方存成了两个 Unicode 形状**：

```text
封套里记的：  Se + c5 a1  + 'qamamKnucklebones.Tier2.png     # U+0161 š，预组合（NFC）
磁盘上实际：  Se + 73 cc 8c + 'qamamKnucklebones.Tier2.png   # s + U+030C 抑扬符，分解（NFD）
```

受影响的是 `Contents/MacOS/resource/…` 与 `Contents/MacOS/resource_adb/…` 下的同名两份文件，两个架构的包各中一次：

```sh
codesign --verify --deep --strict /Applications/MaaEnd.app
# -> a sealed resource is missing or invalid   （退出码 1，实测两片都是）
```

拿 `ditto` 把 bundle 整份搬到 APFS 上再验，照样红 —— 所以**这是产物自带的，不是挂载/复制过程搞坏的**。修复与上面那条完全相同，而且**验过真的有效**：在同一份产物副本上跑 `codesign --force --deep --sign -` 之后，同一条 `--verify --deep --strict` 从退 1 变退 0。

两点要说清楚，别把它当已证结论：

- 它 100% 属于「`--verify --deep --strict` 过不去」那一族，也就是上面自动修复脚本的判定口径；但**本机 Gatekeeper 评估是关着的**，所以「不修就双击会不会被判定损坏」在这台机器上测不出来。我确实把它装上并启动过（`open` 起、AppleScript 退，进程正常、功能正常），这只能说明 **AMFI 不查资源封套**，不能说明 Gatekeeper 会放行。因此 `caveats` 按「首启前修一次」写，而**是否把 `/Applications/MaaEnd.app` 加进 `WatchPaths` / `DEFAULT_APPS`（那是改机器上的 LaunchAgent，不是改仓库）留给用户定**。
- 它同时还是 ad-hoc 签名（`flags=0x2(adhoc)`、`TeamIdentifier=not set`）、没有公证票（`xcrun stapler validate` 说没钉票），所以就算封套修好，Gatekeeper 也仍会拦「无法验证的开发者」—— `caveats` 里那两条命令是一起给的，少一条都不算修完。

## 逐条注意事项

按 token 字母序。每一节是这个 cask 独有的判据与实测结论；跨 cask 通用的规则集中在最后的[通用规则](#通用规则)。

#### arcthumb

本仓第一个「装上 ≠ 生效」的 cask。它是 Quick Look 缩略图扩展（`com.apple.quicklook.thumbnail`），扩展必须被注册并启用才会出现在 Finder 里：上游自己的 `macos/README.md` 就写明 `lsregister` 单独用不够，要 `pluginkit -a <appex>` + `pluginkit -e use -i com.citrussoda.ArcThumb.thumbnail` + `qlmanage -r cache`。这两条**只进 Caveats**，不做成 `postflight` —— 理由就是[上文](#不要用-install-steps-给上游打补丁)那节（沙箱套不上时会把刚解包的 app 删掉）。实测还抓到一个真实坑：**Quick Look 的注册是按路径记的**，这台机器上留有一条指向 `~/Applications/ArcThumb.app` 的 0.11.0 旧注册（`+` = 已启用），于是新装进 `/Applications` 的 0.12.0 看起来完全没作用；只有 `pluginkit -m -v -i <id>` 能看出是谁在供缩略图。查法与 `pluginkit -r` 的解法已写进 Caveats（本次没替机器清旧注册，那是开发者自己的工作副本）。

数据面与校验：扩展是沙箱的，设置**只写一个文件** —— `~/Library/Containers/com.citrussoda.ArcThumb.thumbnail/Data/Library/Application Support/ArcThumb/settings`，上游明确说不用 `UserDefaults`（非沙箱的 helper 写不进沙箱的偏好域），实测 `~/Library/Preferences/com.citrussoda.ArcThumb.plist` 与 `~/Library/Application Support/ArcThumb` 都不存在，所以 `zap` 就容器那一条，和上游 uninstall 里的 `rm -rf` 完全一致。两个架构各做了**三重对照**：上游随包发的 `.sha256` + GitHub asset digest + 本地 `shasum` 全等，且分别挂包核对内层 Mach-O 是 arm64 / x86_64 thin、两片 `minos` 都是 11.0 并与 `LSMinimumSystemVersion` 一致 —— 11.0 恰好等于 Homebrew 自己的支持下限，于是 `depends_on macos: :big_sur` 会被判 redundant、`audit_min_os` 也提前返回，这里就写 `depends_on :macos`。签名是 ad-hoc 但自洽（app 与 appex 的 `--verify --deep --strict` 都退 0），属清 quarantine 那一类，不进 LaunchAgent 列表。`homepage` 暂用仓库地址：产品页 `https://citrussoda.com/en/arcthumb` 从本机 TLS 直接 `SSL_ERROR_SYSCALL`，`brew audit --online` 会因为不可达失败；等接入 Developer ID + 公证（仓库有 `MACOS_SIGN_IDENTITY` 这个开关，没设）之后可以换回去。

#### booruflow

跨平台 Booru 客户端与批量图片下载器（Flutter + Rust）。

产物与架构：发布产物分为 `macos-arm64-nosigned.zip` 与 `macos-x86_64-nosigned.zip` 两套，通过 `arch arm: "arm64", intel: "x86_64"` 双包分流。两份产物解压后的 `BooruFlow.app` 均为对应架构的 64 位 Mach-O thin 二进制，`LC_BUILD_VERSION minos` 与 `Info.plist` 的 `LSMinimumSystemVersion` 均为 `12.0`（SDK 26.5），因此明确声明 `depends_on macos: :monterey`。

版本号与 livecheck：上游 Release tag 格式为 `v0.13.2+42`（语义化版本 + 构建号），产物 URL 必须带完整 tag 才能唯一定位。`version` 采用带构建号的 `"0.13.2+42"`；`livecheck` 搭配 `regex(/^v?(\d+(?:\.\d+)+\+\d+)$/i)` 与 `strategy :github_latest`，实测能精确匹配完整版本，并在把版本降为 `0.13.1+41` 时正确识别出升级。

签名与公证（处置 B）：产物内置 `Contents/_CodeSignature/CodeResources`，`codesign --verify --deep --strict` 退 0，签名自洽；但为 ad-hoc 签名（`Signature=adhoc`、`TeamIdentifier=not set`），无 Developer ID 与公证票，因此属于处置 B 类。首次通过 Homebrew 安装携带 quarantine 标记时会被 Gatekeeper 拦截，在 Caveats 中提供 `xattr -dr com.apple.quarantine "#{appdir}/BooruFlow.app"` 解除隔离，无需重新签名。

沙箱与数据留存：二进制带有 `com.apple.security.app-sandbox` 声明，一切数据落入 `~/Library/Containers/io.github.normalllll.booruflow/Data/`。需要特别注意：容器根目录下的 `Downloads`、`Pictures`、`Desktop`、`Documents` 等子目录均为指向真实用户家目录的软链接，**绝不可直接整容器删除**（否则 `--zap` 会破坏用户真实下载文件）。经实机启动并正常退出验证：
- `Application Support/io.github.normalllll.booruflow/` 下存放 Hive 键值数据库（`settings.hive`、`booru_credentials.hive`、`discovery_tags.hive`）以及 `downloads.db` 下载数据库；
- `Caches/` 下生成 `flutter_engine` 着色器缓存与 `io.github.normalllll.booruflow`（含下载缓存 `booruflow_downloads`）；
- 宿主 `~/Library/Application Scripts/io.github.normalllll.booruflow` 为系统沙箱自动生成的脚本占位目录。
上述可再生路径一并计入 `zap trash`；而用户通过应用下载保存至磁盘的图片文件保持在用户目录内，不予删除。

#### clamless

本仓第一个「真值与 CI 只能选一个」的 cask。`Info.plist` 的 `LSMinimumSystemVersion` 和上游 README 都写 13.0，但 `vtool -show-build` 对 `ClamlessMenu` 与包内 helper `clamless-display` 都给 `minos 26.0`（SDK 26.5）—— 根因在 `scripts/build.sh`：`clang` / `swiftc` 都没带 `-target`，部署目标跟着 macos-26 的发布 runner 走。dyld 认的是 load command，所以 macOS 13–15 的用户装得上、跑不起。本仓「以二进制为准」那条规矩在这里指向 `:tahoe`，代价是 `brew audit --strict --online` 一定红：`cask/audit.rb` 只读 plist（有 `LSMinimumSystemVersion` 就不去看 Mach-O），拿到 `:ventura` 后与 cask 声明不等就 `add_error`，而这条 `add_error` 前面没有 `tap.audit_exception` 的入口 —— 能让它绿的写法只有照抄那个假值。**两个方向都实测过**：`depends_on macos: :tahoe` 时 `brew audit --strict --online clamless` 退 1、只报这一条（`Artifact defined :ventura as the minimum macOS version but the cask declared a depends_on stanza with a minimum macOS version of :tahoe`）；换成 `:ventura` 后退 0、其余 strict + online 检查一项不少全过 —— 也就是这个 cask 离 CI 绿只差那一个假值。SleepBar（2026-09-21）是同一种形状的冲突，当时选择不发；这次先落真值，min_os 这一条按已知失败对待，上游在 `build.sh` 里补上 `-target` 重新发版之后 `:ventura` 就同时是真值且绿。

其余照旧：签名 ad-hoc 但自洽（`_CodeSignature` 在、`--verify --deep --strict` 退 0、无 `Authority`、`TeamIdentifier=not set`）→ 清 quarantine 那一类，不进 LaunchAgent 列表；产物只有 arm64 一片。`auto_updates` 没设的依据是 updater 实现（`src/menubar/main.swift` 里 `URLSession` GET `api.github.com/repos/TCXM/clamless/releases/latest`，回调只弹「去下载」按钮；bundle 内没有 Sparkle、也没有安装动作）→ 提示模型，升级渠道留给 brew。sha256 两个来源（GitHub asset 的 `digest` + 本地 `shasum` 全等）。上游其实算了校验文件 —— `release.yml:63` 用 `shasum -a 256 -c` 验 `dist/Clamless-$VERSION.dmg.sha256`，可 `release.yml:119` 的 `gh release upload` 只传 dmg（还带 `--clobber`），所以校验文件没进 release，等于少一个来源；`--clobber` 也意味着同 tag 原地重传是可能的，autobump 撞上时别只比版本号。`brew livecheck --cask clamless` 实测 `clamless: 0.1.10 ==> 0.1.10`，`strategy :github_latest` 走通。`zap` 两条**未经启动验证**，是读源码定的：`UserDefaults.standard` → `Preferences/local.clamless.menu.plist`，`DebugLog` 在 `main.swift:149` 无条件建 `Logs/Clamless`；登录项走 `SMAppService.mainApp`（`main.swift:784`）由系统托管，没有 LaunchAgent plist 可删。它是 LSUIElement 菜单栏应用、而且要接着外接屏才有意义，本次没有在本机启动，启停实测留给使用者（跑一次再看 `~/Library/Caches/local.clamless.menu` 有没有冒出来）。

#### clipp

两点特殊性。一是**上游自己就发 cask**（README 里写 `brew install martona/tap/clipp`），本 tap 仍收一份：token 各自独立、装了互不冲突，代价只是多一份被 autobump / CI 跟踪的对象，换的是「一个 tap 装齐」的顺手 —— 但要清楚这是在替上游维护，上游那份少列了 `~/Library/Application Support/net.clipp.ios`（`keyvend.sock` 所在，实测启动后就有）与 `~/Library/Application Support/Clipp`（`DataPaths.mm` 定死的加密寄存器快照，装好组之后才出现），也少了 `uninstall quit:`（菜单栏应用）。抄上游文件前先跑 `brew style`：它的 `homepage "https://clipp.net"` 会被 `Cask/HomepageUrlStyling` 判 offense（域名后必须带 `/`）。二是**产物名里没有版本号**（`clipp-macos-arm64.zip`，上游 README 明说链接永远指向最新），看着违反上面「产物文件名带版本号」的前提，其实没有：URL 把版本放在 release tag 那一段（`download/v#{version}/…`），`strategy :github_latest` 读的也是 tag 而非文件名，livecheck / autobump 照常工作。`version` 因此取 tag 的四段式 `1.5.0.160`（= `CFBundleVersion`），不是 `CFBundleShortVersionString` 的 `1.5.0`。残余风险只有一个：上游原地重传同 tag 产物时 sha 会变而版本号不动 —— 该项目每个产物都有 Sigstore attestation，且 `SHA256SUMS.txt` 与 cask 里的 sha 实测对得上。macOS 14 是上游的测试口径而非功能需求（脚注原话「The 14 floor is arbitrary; I just don't have older Macs」），`LSMinimumSystemVersion` 与二进制 `minos` 都写 14.0，所以 `depends_on macos: :sonoma` 照 14 报，别猜更低。

#### ferail

`depends_on :macos` 不是偷懒，是被两条规则夹出来的。上限那边：`LSMinimumSystemVersion` 与唯一那个 Mach-O（`ferail-gpui`）的 `minos` 都是 **11.0**（`plutil` 与 `vtool` 各读一次，两处独立一致），而 11 正好等于 Homebrew 自己的 `HOMEBREW_MACOS_OLDEST_ALLOWED`；于是写 `:big_sur` 会被 `Homebrew/OSDependsOn` 判「redundant minimum macOS version」让 `brew style` 变红 —— 这条**做了证伪**：把那一行临时换成 `depends_on macos: :big_sur` 后 `brew style` 退 1 并原样报那句，改回 `depends_on :macos` 才干净。与 `arcthumb` 同一个位置（那里是 `minos 11.0` 恰好等于下限）。

顺带记一条**「绿了不代表那条断言跑过」**的实例：`audit_min_os` 开头就是 `return if app_min_os <= HOMEBREW_MACOS_OLDEST_ALLOWED`，11.0 命中提前返回，所以 `brew audit --strict --online ferail` 退 0 里**压根没有**版本下限这一项的功劳 —— ferail 的下限完全靠上面那两处独立读数撑着，别拿 audit 的绿当它验过。同一次运行真正验到的是 `version` / `url` / `sha256` / `homepage` / desc 与 token 格式那几类（以及 `--online` 的产物下载与解包）。

其余：签名按上游自己那张表说的「Developer ID signed **and notarized**」成立 —— `codesign -dvvv` 三级 `Authority`（`Developer ID Application: John Knopper (C43N3NG7Z5)`）+ `Notarization Ticket=stapled` + `flags=0x10000(runtime)`，`xcrun stapler validate` 退 0 → 没有任何修复类 Caveats，也不进 LaunchAgent 列表；entitlements 只有 `com.apple.security.cs.disable-library-validation`，**不是沙箱应用**，所以 `~/Library/...` 直接写、不套 `Containers` 前缀，代价是首次访问 Desktop / Documents / Downloads 会弹 TCC 授权（已写进 Caveats）。产物只有 arm64 一片。**不设 `auto_updates`** 的依据读的是实现文档：macOS 那条路是「把 asset 下载到 `~/Downloads`（`.part` 再改名）→ Open 只是挂载 DMG → 装仍由人来」，且自动检查是 opt-in、新装默认关（`docs/features/UPDATES.md`、`PRIVACY.md:79`），也就是 netcatty / ztools / clipp 那一档提示模型。`zap` 只有一条，依据是 `PRIVACY.md:121` 声明 macOS 只有 `~/Library/Application Support/Ferail` 这一个主目录，且上游明说删它不动你浏览过的文件；顺带一条隐私向提醒：那里面存着 Ant Trail 访问记录、Favorites 与重复哈希缓存，`--zap` 会连带抹掉「访问过哪些路径」这份记录。sha256 只有**两个**来源（GitHub asset `digest` + 本地 `shasum` 全等）—— 这个 release 的 6 个 asset 里没有随包校验文件，只有各平台的包和一个 symbols zip。路径同样是读源码/文档定的，**没做启动验证**。

#### folia

是「上游根本没打算签名」的典型。三个 mac workflow 全设 `CSC_IDENTITY_AUTO_DISCOVERY: false`（连找身份都不找），产物就是 linker-signed ad-hoc + 没有 `Contents/_CodeSignature`，`codesign --verify --deep --strict` 报 `code has no resources but signature indicates they must be present` —— 与 micyou / lume-app 同族，`/Applications/Folia.app` 已加进 LaunchAgent 的 `WatchPaths` 与 `DEFAULT_APPS`。上游自己有一篇 `docs/desktop/macos-app-damaged.md`，给的三招是右键打开 / 「仍要打开」/ 清 quarantine，但那台机器上 Gatekeeper 是关着的，**「只清隔离属性够不够」在这边复现不了**，所以按本仓口径仍归到必须重签那一类。`zap` 三条是看着进程验过的：`Application Support/Folia` 里是整套 Chromium profile（`Cache` / `Cookies` / `Local Storage` / `IndexedDB` / 自己的 `Preferences`），而 `Caches/Folia`、`Logs/Folia`、`HTTPStorages/<bundle id>`、saved state 从启动到正常退出全没出现；`Caches/folia-major-updater` 是包内 `app-update.yml` 声明的 `updaterCacheDirName`，只有更新器真下载才会出现，照 `ztools` 的先例保留。注意 `--zap` 会把本地音乐库的索引清掉（存的是曲目路径，音乐文件本身不动）。

`auto_updates` 依旧没设，两层理由：`electron/main.cjs` 里 `autoDownload = false`、`autoInstallOnAppQuit = false`、应用内自动更新是 `ENABLE_AUTO_UPDATE_SETTING_KEY` 的 opt-in、`quitAndInstall` 由界面点出来 —— 形态上是 netcatty 那种提示模型；而**真把那个开关打开也不会成功**：Squirrel.Mac 靠签名一致性装更新，ad-hoc 包不满足，所以 Caveats 里直接写「别开应用内更新，升级走 brew」。发布通道这块是本仓第一种「latest 与 prerelease 混排」的形状：稳定版是 `v0.7.7` 这种 semver tag，而 `limo` / `cielo` / `cielo-wip-…` 全是 **prerelease**（nightly / canary，各自带 `beta.yml` / `alpha.yml`），`strategy :github_latest` 只认非 prerelease 的 latest，所以 autobump 不会被 nightly 带走 —— 与「tag 不带版本号」那类问题不同，不用加 `regex`。

#### hibernal

本仓库自己的应用（`HibernalGlow/hibernal`），从菜单栏或全局快捷键触发一次深度休眠。签名按 cask 里记的：发布产物 **ad-hoc 签名、未公证**（维护者没有 Developer ID），但签名自洽、bundle 是 universal（arm64 + x86_64），所以 Finder 不会判「已损坏」，报的是「无法验证的开发者」—— 归处置 B。Caveats 给的是一次手动放行（System Settings → Privacy & Security → **Open Anyway**），Homebrew 装的东西带 quarantine，所以每次 install / upgrade 之后都要走这一次。

两点别的 cask 没有的形状：

- **首次休眠会要一次管理员密码**，用来装 root helper（`com.hibernal.helper`）跑 `pmset` 序列；之后的休眠不再问。就绪判定比对的是已装 helper 的字节，所以 app 升级不会重新弹密码，除非 helper 本身变了。
- **`zap` 带一个 `sudo` 脚本**去摘那个 LaunchDaemon 与 `/Library/PrivilegedHelperTools/com.hibernal.helper`。helper 是 app 第一次休眠时自己装的、不是 cask 装的，所以它属于 `zap`（opt-in）而不属于 `uninstall`：普通卸载故意留一个能用的 helper 给下次安装。`brew uninstall --cask --zap hibernal` 才会连它一起清掉，这条命令会要密码。

它改的是电源管理状态（`hibernatemode`、standby、powernap、womp），并且会在睡眠前弹出外接盘 —— 这是功能本身，不是副作用，装之前该知道。

#### kanso

本仓第一个「主程序自己就是 CLI」的笔记应用，也是处置 C 里第一个自带原地更新器的。`codesign -dvvv` 给完整三级 `Authority`（`Developer ID Application: Ngonidzashe Mangudya (4973Y692JU)`）+ `Notarization Ticket=stapled` + `flags=0x10000(runtime)`，`codesign --verify --deep --strict` 退 0，`spctl -a -vvv` 打出 `source=Notarized Developer ID` —— 本机 `spctl --status` 是 `assessments disabled`，但这一行仍然有信息量（见 `mectrics` 那条）。上游 README 自己就写「signed with a Developer ID and notarized by Apple」，与实测一致，所以没有任何修复类 Caveats。

`depends_on arch: :arm64` 不是猜的：这个 release 的 macOS 产物只有 `Kanso-<ver>-macos-arm64.dmg` 与 `.app.tar.gz` 两个，`lipo -archs` 是 arm64 thin，上游 README 明说 macOS 只发 Apple silicon。`depends_on macos: :ventura` 取自 `Info.plist` 的 `LSMinimumSystemVersion = 13.0`；二进制 `LC_BUILD_VERSION minos 11.0`（SDK 15.5）只是链接器默认下限，LaunchServices 认的是 plist 的 13.0，而 `audit_min_os` 有 plist 就直接读 plist —— 与 `ferail` / `maaend` 那种「plist 低于 `HOMEBREW_MACOS_OLDEST_ALLOWED` 就提前 return」不同，这次下限这一条是真跑过的，`brew audit --strict --online hibernalglow/tap/kanso` 退 0。

`auto_updates true` 依旧按「会不会自己换 bundle」判，不是看有没有 Sparkle —— 包里没有 `Sparkle.framework`，走的是自己的签名清单：release 里带 `latest.json` + `latest.json.sig`，二进制字符串写明「The app takes an update only when `latest.json.sig` verifies against one」，Settings > Updates 有 "Download and install updates automatically"。用隔离 `HOME` 新开一次生成出来的 `config.json` 实测是 `"updates": {"autoInstall": true}`（默认开），所以设标记，Caveats 里写清自更新之后补一次 `brew upgrade --cask kanso` 对齐。

`binary` 给的是 `Contents/MacOS/kanso` 本身：`kanso --help` 列出 `capture` / `import` / `mcp` / `serve` / `service` / `update` / `theme` / `icon-theme` / `plugin` / `api-key` / `sticky`，无参数时才开 GUI —— 与 `arcthumb` 同形，不需要另找 helper。同目录的 `kanso-plugin-host` 与 `kanso-pdf-worker` 是内部 helper，不暴露。真装 + `brew uninstall --cask --zap` 实测：app 落到 `/Applications/Kanso.app`、`kanso` 软链到 `$(brew --prefix)/bin/kanso`、卸载后两者都干净。

`zap` 那三条是**在隔离 `HOME` 下启动 + 正常退出**之后定的，结论是「只剩一个目录、但这个目录不能删」：应用只生成 `~/Library/Application Support/Kanso`（`config.json`、`kanso.db` 及 WAL、`backups/`、`logs/`、`control.sock`、`.lock`），`Caches` / `HTTPStorages` / saved state / `Containers` 在该 HOME 下一个都没出现 —— entitlements 只有 `device.audio-input` 与 `personal-information.calendars`，不是沙箱应用，但它压根不用 UserDefaults，设置全写在数据目录的 `config.json` 里。那个目录装的是用户的**全部笔记与备份**，按 `lume-app` 那条红线刻意不进 `zap`，只在 Caveats 给手删命令。**隔离 `HOME` 有个盲区**：`~/Library/Preferences/` 由 cfprefsd 按真实用户写，不受 `$HOME` 影响，所以这种观测看不见它；本机真跑一次之后 `~/Library/Preferences/app.kanso.Kanso.plist` 确实出现（里面只有 macOS 的 `NSAutoFillHeuristicControllerEnabled = false`），于是把它列进 `zap`。`zap` 另外两条来自二进制字符串、属「按上游声明保留」：`kanso service install`（opt-in）才建 `~/Library/LaunchAgents/app.kanso.serve.plist` 与 `~/Library/Logs/Kanso/serve.log`，启停实测里没有出现。

其余核对：产物名与 tag 都带版本号（`Kanso-0.10.6-macos-arm64.dmg`）；sha256 **三源全等**（上游随包发的 `SHA256SUMS` + GitHub asset `digest` + 本地 `shasum`）；`brew livecheck --cask hibernalglow/tap/kanso` 报 `0.10.6 ==> 0.10.6`。

#### lume-app

轻量虚拟机管理器，处置 A：可执行文件 linker-signed ad-hoc、签名声明有密封资源却没有 `Contents/_CodeSignature`，装完必须按[已知上游问题](#签名不一致时要先重签名)那条重签名，已加进 LaunchAgent 的 `WatchPaths` 与 `DEFAULT_APPS`。

`zap` 这里刻意**不列用户的 VM 镜像** —— 那是用户内容，删了就没了。同一类取舍的反方向见 `ztools`：那里连用户自己装的插件都会被 `--zap` 清掉。

#### maaend

版本下限是这个 tap 里最纠结的一片，三处读数互相打架。`LSMinimumSystemVersion` 写 `10.13`；两片主二进制彼此就不一致（arm64 是 `LC_BUILD_VERSION minos 11.0`，x86_64 是老的 `LC_VERSION_MIN_MACOSX 10.13`）；把 arm64 那个包里的 Mach-O 逐个 `vtool -show-build` 扫一遍，结果是 **14 片 `minos 13.3`**（11 个 `maafw/libMaa*.dylib` + `maafw/MaaPiCli` + `maafw/plugins/libMaaPluginDemo.dylib` + `agent/cpp-algo`）、4 片 11.0（主二进制自己 + `libfastdeploy_ppocr` / `libonnxruntime.1.19.2` / `libopencv_world4`）、1 片 12.0（`agent/go-service`），另外 5 个 `maafw/MaaAgentBinary/minitouch/*` 是安卓 ELF、mac 上压根不加载（所以真实下限只能从 13.3 那批读，别被它们干扰）。dyld 是按 load command 拒人的，所以真实下限就是 13.3，plist 那句完全是摆设。这里写 `depends_on macos: :ventura`（13.0）而不是 `:sonoma`：`:ventura` 是**不高于真值的最粗符号**，代价是 macOS 13.0–13.2 仍会「装得上、起不来」；写 `:sonoma` 则把 13.3–13.x 整体挡在门外，而那批人走 ADB 控制器并不碰 14 的限制，那是更假的值。另外别把这次的 `brew audit --strict --online maaend` 退 0 当下限被验过 —— `audit_min_os` 只读 plist，拿到 10.13、低于 `HOMEBREW_MACOS_OLDEST_ALLOWED`(11) 就提前 return，**这条检查压根没跑**（与 `ferail` 同形）。还有一条不在任何 plist 里：`libMaaMacOSControlUnit.dylib` 里写死 `macOS 14.0 or later required for ScreenCaptureKit`，也就是**「macOS 窗口」控制器实际要 14+**，13.3 上能起进程但那条路子不通，已写进 `caveats`。

数据目录是框架共享的，`zap` 因此只能按文件名挑。启动 + 退出实测：所有落点都在 `~/Library/Application Support/MXU/` 底下 —— 不是应用名目录，因为 `get_app_data_dir()`（MistEO/MXU `src-tauri/src/commands/utils.rs`）在 macOS 分支里**硬编码** `Application Support/MXU`，MaaEnd 自己的东西靠**文件名**区分：`config/mxu-MaaEnd.json`（40 KB，实例与任务配置，就是用户的全部设置）与 `cache/config_backup/mxu-MaaEnd-<时间戳>.json`（滚动备份）。同目录里另外那些**都不进 `zap`**：`config/maa_option.json` 是 MaaFramework 的全局运行项、`cache/etag-index.json` 是通用抓取缓存、`debug/*.log` 是日志、`~/Library/Caches/com.misteo.mxu` 用的是 **MXU 的 bundle id 而不是 `com.maaend.app`** —— 任何别的 MXU 系应用都会跟它们同写一处，`--zap` 顺手清就是把别人的一起抹了。没有偏好 plist、没有 saved state、没有 HTTPStorages（退出之后逐项看过），bundle 自身也**一个字都没写**。这次只跑了一轮启停、没真跑过任务，跑任务会往 `debug/` 里落识别图与日志，那条路径不在 `zap` 里、想彻底清就按 `caveats` 的说法自己删。

设了 `auto_updates true`，判据仍是「会不会自己换 bundle」，读的是实现。MXU 前端 `src/components/InstallConfirmModal.tsx` 把 `targetDir: basePath` 传给 `installUpdate()`，而 `basePath` 就是 `get_exe_dir()`（`interfaceLoader.ts`，macOS 上 = `/Applications/MaaEnd.app/Contents/MacOS`）；`apply_full_update()` 随后把更新包内容**原地覆盖进那个目录**，被替换的旧条目挪进 `Contents/MacOS/cache/old`。所以应用自己升过一轮之后 tap 里的 `version` 当场过期，`caveats` 里写了「要么别用应用内更新，要么补一次 `brew upgrade --cask maaend` 对齐」。**注意这条是读实现定的，没有真跑过一次更新**（更新要 MirrorChyan 或 GitHub 下载几百 MB 的包）。

其余核对：产物名与 tag 都带版本号（`MaaEnd-macos-<arch>-v<ver>.dmg`，v2.28 / v2.29 / v2.30 三代命名一致），两个架构的 sha256 **两源全等**（GitHub asset 的 `digest` + 本地 `shasum`，这个 release 不随包发校验文件）；`brew livecheck --cask maaend` 双向验过 —— 版本号正确时报 `2.30.1 ==> 2.30.1`，把 `version` 临时改成 `2.30.0` 时报 `2.30.0 ==> 2.30.1`。`homepage` 用 `https://maaend.com/`：这个域名**直连 DNS 会超时、走代理 200**，所以第一次 `brew audit --online` 以 `curl (18) Transferred a partial file` 失败，带代理重跑才退 0（与 `arcthumb` 那次「产品页不可达就退回仓库地址」不同，这里网站是活的，别改回仓库地址）。签名与封套那部分见[maaend 的另一种封套成因](#maaend-的另一种封套成因)。

#### mectrics

本仓第一个「签名、公证、Sparkle 三样都齐」的 cask，也是 `auto_updates` 那条判据的对照组。`spctl -a -vvv` 出现 `source=Notarized Developer ID`（`Developer ID Application: Faruk KAMÇICI (G88QSG6V2M)`），所以没有任何修复类 Caveats —— 注意这一行在**本机 Gatekeeper 评估关着时仍然有信息量**：ad-hoc 的 my-window-pip 只给 `origin=`、不给 `source=Notarized Developer ID`。`auto_updates` 的差别这次落到了一个可查的 key 上：mectrics 的 `Info.plist` 里**显式**写 `SUEnableAutomaticChecks = false`（上游 README 也这么说：只有你主动点 Settings → Check for Updates 才会查），所以不设；status-trio 同一个 key 根本不存在，Sparkle 在未指定时按开启处理，所以那份设了 `auto_updates true`。两边都不是「有没有 updater 依赖」的判断。

另外三点实测：产物名不带版本号（v1.6.0 → v1.8.0 一路都叫 `Mectrics.dmg`，版本只在 tag 段，`github_latest` 照常工作，与 `clipp` 同形）；包里带一个**独立的只读 CLI** `Contents/Helpers/mectrics`（universal，`mectrics check` 只报规则不改设置），所以这里给了 `binary`，而上游自己的「Install CLI…」是在 `/usr/local/bin` 建软链 —— Intel 上那正好是 Homebrew 的 bin，两条路只能选一条，已写进 Caveats。`zap` 三条是启动 + 退出实看到的：`Application Support/Mectrics`（两个 JSON 日志）、App Group 容器 `group.com.mectrics.app`（`widget-snapshot.json`）、以及偏好域（Sparkle 的 `SUHasLaunchedBefore` 也在里面）；`Caches/com.mectrics.app`、`HTTPStorages`、saved state 都没出现，所以没列。

#### menu-bar-dock

菜单栏版 Dock（`EthanSK/Menu-Bar-Dock`）。**这个 cask 的签名尚未按[上面那两个命令](#签名与公证的三类处置)逐项复核**，所以收录表里「处置」列留空；cask 里没有修复类 Caveats，只有下面两条行为提醒。

设了 `auto_updates true`，判据还是「会不会自己换 bundle」：bundle 里带 Sparkle 2.6.4，`SUFeedURL` 指向 `https://www.menubardock.com/appcast.xml`，并且 `SUEnableAutomaticChecks` 与 `SUAllowsAutomaticUpdates` 都开着 —— 也就是每日自动检查、由 Sparkle 自己装更新，属 status-trio / pelmet 那一档，不是 netcatty 那种提示模型。所以应用自更新之后 tap 里的 `version` 就过期，Caveats 里写了「补一次 `brew upgrade --cask menu-bar-dock` 对齐，或者干脆不用应用内更新」。

版本下限这次没有 `clamless` 那种冲突，但形状值得记：主可执行文件 `minos 10.15`、`LSMinimumSystemVersion` 一致，而包内那个登录项 `Launcher.app` 是 `minos 10.14`、Sparkle 的 helper 10.13、附带的 Swift dylibs 10.9 —— 以主可执行文件为准，真实下限 10.15。它低于 `HOMEBREW_MACOS_OLDEST_ALLOWED`，所以声明写成 `depends_on :macos`（写版本号等于写一条 Homebrew 拦不住的约束）。`brew audit` 在这里看不见任何细节：`audit_min_os` 读 plist 拿到 10.15，低于下限就提前 return。

两条使用提醒：首次启动会注册那个登录项（「Launch at login」默认开着），上游 README 也建议把 Dock 设成自动隐藏。`zap` 只有两条（`~/Library/Logs/Menu Bar Dock` 与偏好 plist），依据是读源码 —— 沙箱 entitlements 被上游关掉了（右键菜单要能退掉别的应用），所以偏好落在普通的 `~/Library/Preferences/<bundle-id>.plist`，Sparkle 的记账也在同一个域里，没有任何东西写 Application Support / Caches / HTTPStorages。**这一条同样没做启停实测**，路径是按源码定的。

#### micyou

处置 A 的原始样本：plist 写 `10.13`、二进制 `minos 11.0`，所以 `depends_on` 是 `depends_on arch: :arm64` + `depends_on :macos`（`:big_sur` 会被判 redundant）。装完必须重签名，已加进 LaunchAgent 的 `WatchPaths` 与 `DEFAULT_APPS`。它还需要一个虚拟音频设备才能把手机声音暴露成系统输入，这条写在 Caveats 里（`brew install --cask blackhole-2ch`）。附带两个 CLI：`micyou-cli` / `micyou-tui`，用 `binary` 暴露出来。

#### my-window-pip

属于 reinplayer 那一类：签名自洽，但没公证。`codesign -dvvv` 给的是 `Authority=MyWindowPip Release Signing`、`TeamIdentifier=not set`、`flags=0x0(none)` —— 上游 README 自己写明是**自签证书、未经 Apple 公证**。但 `Contents/_CodeSignature` 在、`codesign --verify --deep --strict` 退 0，所以它不是「损坏」，macOS 报的是「无法验证的开发者」而不是「已损坏」；同理它的判定门能过，**不进 LaunchAgent 的 `WatchPaths` / `DEFAULT_APPS`**（那里只收必须重签的坏包），Caveats 给的是清 quarantine（或右键 → 打开 一次）。另外它必需的「屏幕录制」授权按**固定路径 + 固定签名身份**存活，cask 装进 `appdir` 正好对上，上游那句「别从 DMG / 下载目录直接跑」正是这个原因。

也没设 `auto_updates`，这次是读了实现才确定的。`Sources/my-window-pip/Updater.swift` 是手写的（`URLSession` + `CryptoKit` 校验上游随包发的 `.dmg.sha256`，无第三方依赖）：`checkSilently` 启动时只查询、回调里也只弹提示，下载要点「下载并安装」才开始，下完**打开挂载好的安装窗，由用户自己把 app 拖进 Applications** —— 典型的提示模型，后台不会静默换版本，所以升级渠道留给 Homebrew。`zap` 那四条的依据：应用自己写的只有 `Preferences.swift`（`UserDefaults.standard` 封装）和 `Log.swift`（`~/Library/Logs/MyWindowPip/MyWindowPip.log`，2 MB 滚动），`Caches` / `HTTPStorages` 两条是系统替它建的，四条都在**启动 + 退出**之后实测存在；上游 README 亦称捕获帧只在内存与显存、正常路径一个字都不写，所以这里没有任何用户内容。

#### netcatty

签名是正常的，不需要重签名。`codesign --verify --deep --strict` 与 `codesign -v` 都退 0，`Contents/_CodeSignature` 存在，`spctl -a` 判 `accepted / source=Notarized Developer ID`（`Developer ID Application: Qi Chen (H7WS5L2ML4)`）。所以它既不进 `caveats`，也不进 LaunchAgent 的 `WatchPaths` / `DEFAULT_APPS` 列表 —— 那个列表只收纳带缺陷的 cask。写新 cask 前先按上文验一遍签名，能提前判断要不要走修复流程。

同样没有设 `auto_updates true`，理由和 `splayer-next` 不同。它是签名 + 公证齐备的 Electron 应用，产物里也确实有 `app-update.yml`（`updaterCacheDirName: netcatty-updater`），但它的更新是「提示模型」：检查更新由界面里的操作触发，代码里写死 `autoInstallOnAppQuit = false`，即后台不会静默换版本。既然应用不会绕过 Homebrew 自行升级，就让 Homebrew 继续当升级渠道，`brew outdated` 才有意义。**判断依据是可执行的，不是看有没有 `electron-updater` 依赖**：查 `codesign -dv` 是否有 Developer ID，再看产物里 updater 的实际行为。

#### nigate

1.6.4 是上游把 Electron 整套换掉后的原生 Swift / SwiftUI 版，这条基本是重写。签名从处置 A 挪到**处置 B**：`codesign -dv` 仍是 `Signature=adhoc` + `flags=0x2(adhoc)`，但包里已经有 `Contents/_CodeSignature/CodeResources`，`codesign --verify --deep --strict` 直接退 0（连内嵌的 `NigateFSKitExtension.appex` 一起过）。「声明有资源却没有封套」那个矛盾没了，`repair.sh` 会对它直接 `continue`，`/Applications/Nigate.app` 因此**不再**进 LaunchAgent 的 `WatchPaths` / `DEFAULT_APPS`。首启被拦纯粹是 ad-hoc + 未公证 + Homebrew 的 quarantine，Caveats 只给 `xattr -dr com.apple.quarantine`；DMG 里那个 `提示损坏？点我.command` 做的就是 `xattr -cr`。每次升级都要重做一次。

产物从「arm64 / intel 双 DMG」变成**单个 `Nigate-1.6.4.dmg`**：`lipo -info` 只有 arm64 thin，`minos 14.0`（`LSMinimumSystemVersion` 也写 14.0），上游 release note 明说 Intel 请留在 1.4.5，于是 `depends_on arch: :arm64` 加 `depends_on macos: :sonoma` 这回都是真值，`brew audit --strict --online` 退 0。包内 `Contents/Extensions/NigateFSKitExtension.appex` 的 `minos 15.4` 只是可选 FSKit 后端的门槛，不是 app 本体的下限。

**FSKit 扩展要单独配置，但这个产物配不通。** 扩展的 `EXAppExtensionAttributes.EXExtensionPointIdentifier = com.apple.fskit.fsmodule`、module id `io.hoochanlon.github.NigateFSKitExtension`；系统侧入口是「系统设置 → 通用 → 登录项与扩展 → 文件系统扩展」，也可 `open "x-apple.systempreferences:com.apple.ExtensionsPreferences?extensionPointIdentifier=com.apple.fskit.fsmodule"` 直接跳（`DependenciesPane.swift` 里那个按钮就是这么写的）。应用自己给的验证命令是 `pluginkit -m -v -p com.apple.fskit.fsmodule -i io.hoochanlon.github.NigateFSKitExtension`，控制面判定通过后才能在「设置 → 挂载后端」选 FSKit (Native)；默认 ntfs-3g (Compatibility)，且 FSKit 挂载失败**不会静默回退**。

根因写在 `macos/Scripts/build.sh` 里：`fskit.mount` / `fskit.fsmodule` 是 Apple 受限 entitlement，ad-hoc 或未获授权的签名一旦写入，`taskgated` 会在启动时 SIGKILL；只有 `DEVELOPER_ID_APPLICATION` + `FSKIT_RESTRICTED_ENTITLEMENTS=1` 那条分支才会嵌进去。发布包走 ad-hoc 分支，实测 app 无 entitlements、appex 只有 `com.apple.security.app-sandbox`、`TeamIdentifier=not set`；上游本地化文案也直说「ad-hoc 本地构建通常不会出现在系统设置的文件系统扩展列表」。本机 macOS 27.0.1 实测：`FSClient.shared.installedExtensions` 只有系统自带 4 个（exfat / msdos / ftp / DeviceFS）；`lsregister -f` 加 `pluginkit -a <appex>` 能把它注册进 pluginkit、`pluginkit -e use` 把选举改成 `+`，但 FSClient 仍不认 —— 而 `FSKitControlPlaneService.probe()` 在 FSClient 查不到时会**退回 pluginkit 证据**判 `extensionInstalled/Enabled = true`，界面于是误报「FSKit 可用」。这正是上游说的「仅在系统设置中启用扩展可能还不够」。结论：日常后端保持 ntfs-3g；要真用 FSKit 得自己拿带 FSKit 授权的 Developer ID 重签构建，cask 修不了。手动注册过的用 `pluginkit -r <appex 路径>` 撤销 —— pluginkit 注册在系统插件库，`--zap` 删不到。

`zap` 五条是读 tag 源码 + 两次启动退出后复查对出来的：`SettingsStore.swift` 把设置写成 `~/Library/Application Support/Nigate/settings.json`（`load()` 里就 `createDirectory`，所以即使什么都没存目录也在），窗口尺寸落在 `~/Library/Preferences/io.hoochanlon.github.plist`，沙盒化的 FSKit 扩展由 containermanagerd 建出 `~/Library/Containers/io.hoochanlon.github.NigateFSKitExtension`；`Caches` / `HTTPStorages` / `Logs` / `savedState` 一个都没出现，所以不列。另两条是给**从 1.4.5 升上来**的机器留的：全新安装不会再生成 `~/Library/Application Support/free-ntfs-for-mac` 和 `~/Library/Caches/free-ntfs-for-mac-updater`，但 `brew upgrade` 不跑 `--zap`，这次真机从 1.4.5 升到 1.6.4 后前者还剩 1.3 MB，所以按兼容路径保留在 `zap` 里。另有**不在** `zap` 里的一条：`KeychainStore.swift` 把管理员密码存成 service = `io.hoochanlon.github` 的通用密码，而 `savePassword` 默认就是 `true`，`brew uninstall --zap` 删不掉钥匙串项，只能在 Caveats 里提醒。

依赖仍是系统级的，但形态变了。1.4.5 是打包的 `node-pty` 终端跑 jsdelivr 上的 `kunai.sh` / `ninpo.sh`（`curl | bash`，`ninpo.sh` 会把 macFUSE 从系统摘掉）；1.6.4 的 `Installer.swift` 改成把脚本写进临时目录、用 `osascript` 让 **Terminal.app** 执行，内容是 `brew install --cask macfuse`（装过就 `reinstall`）、`brew tap gromgit/homebrew-fuse`、`brew install gromgit/fuse/ntfs-3g-mac`（回退 `ntfs-3g`）、`brew install fswatch`。CDN 拉脚本和「卸载依赖删 macFUSE」都没了，但仍是管理员权限 + 系统级改动：Apple Silicon 装 macFUSE 要进 Recovery 改安全策略，本机若已为别的东西装了 macFUSE / ntfs-3g，先读一遍再点。app 自己还会为挂载 / 卸载 / 修复 / 重命名 / 重置 / 格式化弹密码框（`Privilege.swift` 直接 `sudo -S`）。应用内帮助把 `sudo spctl --master-disable` 当最后手段，那是全局关 Gatekeeper，用上面的 `xattr` 就够了，别照做。

行为也换了：默认后端 MacFUSE + `ntfs-3g`，macOS 15.4+ 可在设置里切 FSKit；自动读写**常开**，插盘就改挂 RW；关窗只是隐藏菜单栏 app，退出要从菜单栏图标或标题栏并确认对话框；「开机自启」走 `SMAppService`，`brew uninstall` 不会替你注销。上游仍不发校验文件，sha256 只有下载实测这一个来源（这次是单个 asset，不是两片）。v1.6.4 发布于 2026-11-14，上游 README 照样让人去 `/tags`，但 `releases/latest` 指的就是它，livecheck 与 autobump 不受影响。

#### opennow

第二个「Developer ID + 公证 + hardened runtime 三样齐、装完即用」的原生应用（前面只有 `pelmet`），也是 `auto_updates` 那条判据第三次落在「会不会自己换 bundle」上。公证按老规矩两处对：`codesign -dvvv` 给完整三级 `Authority`（`Developer ID Application: MUHAMMED EMIN YILMAZER (VR766AGP7G)` → Certification Authority → Apple Root CA）加 `Notarization Ticket=stapled`、`xcrun stapler validate` 退 0，`spctl -a -vvv` 才打出 `source=Notarized Developer ID`。**上游 README 那句「The macOS app is not notarized」在 nightly 段落里**，v1.0.1 的 `RELEASE-INFO.json` 明写 `"macos": "Developer ID; notarized; stapled"`，bundle 也一致 —— 照 README 写 Caveats 就写错了。`auto_updates` 的依据照旧不是「有没有 updater 依赖」，而是它动不动 bundle：`update_apply/mod.rs:240-254` 在被替换安装的**同级目录**建 `.opennow-update-<128 位随机 hex>` 暂存（macOS 上就是 `/Applications/` 底下），`bundle.rs` 挂 DMG、要求新 bundle 的 `TeamIdentifier` 与已装那个一致，然后原地换掉 → 换过一次 tap 里的 `version` 就过期，所以设标记并在 Caveats 里写清「应用自己升过后跑 `brew upgrade --cask opennow` 对齐」。附带一条本仓第一种形状：**更新中途被打断会在 `/Applications` 留下那个隐藏暂存目录，`brew uninstall --cask` 不会替它收拾**。

版本下限这次**没有** clamless 那种冲突，而且成因值得记：这个 bundle 的 `Info.plist` **压根没有** `LSMinimumSystemVersion` 键，于是审计的 `cask_bundle_min_os` 走 Mach-O 回退分支，`vtool -show-build` 给 `minos 13.0`（SDK 15.5），与上游「macOS 13+」一致 → `depends_on macos: :ventura` 同时是真值和审计推出来的值，`brew audit --strict --online opennow` 实测退 0。这次的绿**做过证伪**：改成 `:tahoe` 后同一命令退 1、仍报 `Artifact defined :ventura ... but the cask declared ... :tahoe` —— 那个 `:ventura` 只可能来自 Mach-O，所以「plist 缺键就回退读二进制」这条不是推的，是拿一次红验出来的。产物只有 arm64 一片（上游原话 "Intel Macs are not included"）；sha256 三重对照（上游随包发的 `SHA256SUMS` + GitHub asset `digest` + 本地 `shasum` 全等，每个 asset 还各带一个 `.manifest.json`，那是它更新器的 ed25519 签名清单，不是校验文件）。`homepage` 用 `https://opennow.zortos.me/`：仓库的 homepage 字段是空的，`opennow.app` 只是 Qt 的 `organizationDomain`（解析不到），而 README 里链的这个站标题就是「OpenNOW — Open-source GeForce NOW client」。

`zap` 只有一条，而且是**故意只有一条**。设置与账号数据全在 Rust 核心那个目录（`opennow-core/src/settings.rs:828-830` → `~/Library/Application Support/OpenNOW`，里面是 `settings.json`）；Qt 侧 `QSettings` 只出现在 `AppController.cpp:399-413` 的 `#ifdef Q_OS_WIN` 分支里，也就是 **macOS 上不写偏好 plist**，别按惯例补 `~/Library/Preferences/io.github.opencloudgaming.OpenNOW.plist` 那条。反过来 `~/Pictures/OpenNOW/{Screenshots,Recordings}` 是它落截图与录屏的地方（`opennow-core/src/media.rs:18-20`），属用户内容，按 / `lume-app` 那条红线**不进 `zap`**，只在 Caveats 里告诉人自己去删。以上路径全是读源码定的，**没做启动验证**（它要 NVIDIA 账号登录、还要有可串的游戏才有意义），所以启停实测与 `Caches` 有没有东西仍欠一次。

#### pelmet

第二个设 `auto_updates true` 的 cask，判据与 `status-trio` 同一条：`Contents/Frameworks/Sparkle.framework` 在那儿，用户点了 Install 就是**原地换 bundle**，tap 里的 `version` 当场过期（上游把它写得很明白：`SUAllowsAutomaticUpdates = false`、6 小时轮询、"explicit approval before Install and Relaunch"）。

上游自己有 tap（`brew install --cask ismatBabirli/pelmet/pelmet`，仓库里的 `Casks/pelmet.rb` 是 canonical 源、release workflow 每次同步 `version` + `sha256`），所以收我们这份的唯一意义是那几处实测出来的差异：它的 cask **没有 `depends_on arch: :arm64`**，而产物实测只有 arm64 一片（dmg 和 zip 各 `lipo -archs` 一次都一样）→ Intel 用户装得上跑不了；没有 `auto_updates`；没有 `uninstall quit:`（菜单栏应用）；另外它写了 `verified:`，本仓不写（Homebrew 已废弃该参数）。这三条值得回上游一个 issue，发不发你说。

公证这一项按前面那条规矩验：`codesign -dvvv` 有完整三级 `Authority`（Developer ID Application: Ismat Babirli (FBH9JL8MB9) → Certification Authority → Apple Root CA）加 `Notarization Ticket=stapled`，`spctl -a -vvv` 才打出 `source=Notarized Developer ID`。`minos 13.0` 与 `LSMinimumSystemVersion` 一致 → `:ventura`；sha256 三重对照（上游随包发的 `checksums.txt` + GitHub digest + 本地 `shasum`）。`zap` 里只有偏好 plist 是**启动 + 退出**实测落地的（里面同时存着应用设置、Sparkle 首启标记和 `lastAcknowledgedWhatsNewVersion`），其余三条照上游列表保留。

> [!NOTE]
> 一个容易看错的点：上游 README 说「不需要任何特殊权限」，那只针对隐藏 / 显示的主机制（撑宽分隔符把图标推出屏外，同 Hidden Bar / Dozer）。它**可选**的 one-click access 要辅助功能权限，本次首启就在偏好里写下了 `didPromptForAccessibility` / `awaitingOneClickGrant` —— 两句不矛盾，别据此判断它「说话不算数」。

#### pilinara

B 站第三方客户端 `PiliNara`（`Starfallan/PiliNara`，PiliPlus 的 fork，Flutter + FlutterMPV），同一个 tag 同时发 Android / iOS / Linux / Windows / macOS 产物，这里有的是那份 universal DMG（`lipo -archs` 实测 x86_64 + arm64 两片）。`LSMinimumSystemVersion` 与 Mach-O `minos` 都是 12.0 → `depends_on macos: :monterey`。sha256 两源全等：GitHub asset `digest` 与本地 `shasum` 都是 `7a8f4d23…`（上游不发校验文件）。bundle 里没有 Sparkle，只有 Flutter 侧的更新检查（`lib/utils/update.dart`：查 GitHub Release 后给下载按钮 / 打开浏览器，**不原地换 bundle**），按既有判据**不设** `auto_updates`。

上游 tag 完全不能拿来拼 URL：`2.1.6.1` 的资产叫 `2.1.6+6077`、`2.0.9.1-Mydeimos` 的叫 `2.0.9+5404`，tag 和资产基版本号不是一回事。所以 `version` 写成资产里的 `2.2.0+6231`，URL 的 tag 段取 `version.split("+").first`，livecheck 走 `strategy :json` 打 `releases/latest`，从 macOS 资产名里正则抓 `版本号+build`。实测两头都过：`brew livecheck` 当前报等值（`2.2.0+6231 ==> 2.2.0+6231`），把 `version` 临时改成 `2.1.6+6057` 时报升级（`==> 2.2.0+6231`）。代价是上游哪天再发一个带 `.1` / 后缀的 tag，tag 段会拼错、autobump 的 PR 会 404，人工改一次即可 —— 这是「上游产物名带版本号但 tag 不带」的折中。

签名是处置 B：`codesign -dvvv` 给 `Signature=adhoc` / `TeamIdentifier=not set`，但 `Contents/_CodeSignature` 齐、`codesign --verify --deep --strict` 退 0；本机 `spctl` 因 Gatekeeper 评估关着只会回 `accepted`，没有公证证据。caveats 给清 quarantine 的命令。沙箱应用（`com.apple.security.app-sandbox`），bundle id 还是 Flutter 占位 `com.example.pilinara`，数据全在容器里；「启动 + 退出」实测落地的是 `hive/`（Hive 的 settings / account / historyword / watchprogress 等）、两处 Caches 和 `Documents/.pili_logs.json`，另外 `~/Library/Application Scripts/com.example.pilinara` 也建了。`Application Support/com.example.pilinara/download` 是离线视频目录（`lib/utils/path_utils.dart:12-23` 的 `defDownloadPath`），属用户内容，**刻意不进 `zap`**，只在 Caveats 里说明。容器根也不列：`Data/` 里是指向真实桌面 / 文档 / 下载等目录的符号链接。测试副本与它产生的数据已清掉。

#### pipixiv

Compose Multiplatform 写的第三方 Pixiv 客户端（`darriousliu/PiPixiv`），支持国内直连，tag 与资产基版本号都规整（`v2.6.1` → `PiPixiv-v2.6.1-macos-arm64.dmg`），livecheck 用 `:github_latest` 配 `/^v?(\d+(?:\.\d+)*)$/i` 即可。产物只有 arm64 一片 → `depends_on arch: :arm64`；`Info.plist` 的 `LSMinimumSystemVersion` 是 12.0 → `depends_on macos: :monterey`（`brew audit --strict` 实测两处一致）。sha256 两源全等：GitHub asset `digest` 与本地 `shasum` 都是 `c2369b40…`。

签名是处置 B：`codesign -dvvv` 给 `Signature=adhoc` / `TeamIdentifier=not set`，但 `Contents/_CodeSignature` 齐、`codesign --verify --deep --strict` 退 0；本机 `spctl` 因 Gatekeeper 评估关着只会回 `accepted`，没有公证证据。caveats 给清 quarantine 的命令。二进制里没有 Sparkle / appcast / auto-update 相关字符串，按既有判据**不设** `auto_updates`。

`zap` 只有一条：实测启动 + 退出 2.6.1 后，SQLite 数据库（`databases/pixiv_db` 连 `-wal` / `-shm` / `.lck` 四个 sidecar）与 MMKV 设置 / 屏蔽列表（`mmkv/`）全部落在 `~/Library/Application Support/PiPixiv`，`Preferences` / `Caches` / `Containers` / saved state 都没出现。bundle id 是 `com.mrl.pixiv`，但数据目录用的是产品名 `PiPixiv`，别按 bundle id 猜路径；用户自己下载的图片可能在任意目录，**刻意不进 `zap`**。测试副本与它产生的数据已清掉。

#### pixelgram

Telegram 桌面客户端（Kotlin + Compose Multiplatform，TDLib 通过 TDLight），产物只发 `pixelGram-<ver>-macos-arm64.dmg`，上游 README 明确写「Intel Macs are not supported」，所以 `depends_on arch: :arm64`。`Info.plist` 的 `LSMinimumSystemVersion` 与主 Mach-O 的 `minos` 都是 11.0；11.0 正好是 Homebrew 自己的支持下限，写 `depends_on macos: :big_sur` 会被判 redundant，所以用 `depends_on :macos`。sha256 两源全等：上游随包发的 `SHA256SUMS-macos.txt` 与 GitHub asset `digest` 都是 `cff3a7ca…`，本地 `shasum` 也对上。

签名 ad-hoc、无 Developer ID（`codesign -dvvv` 里 `Signature=adhoc` / `TeamIdentifier=not set`，`--verify --deep --strict` 退 0，`spctl -a -vvv` 无 `source=Notarized Developer ID`）→ 处置 B，caveats 给清 quarantine 的命令；上游 README 自己也写了 `xattr -dr com.apple.quarantine /Applications/pixelGram.app`。bundle 里没有 Sparkle，只有自研 `Updater` / `ApplyUpdate`：macOS 分支下载 DMG 后 **把盘挂起来、提示你手动拖进 Applications**（类里就一句 `Drag pixelGram into Applications to finish.`），不是原地替换 bundle，所以**不设** `auto_updates`。这也意味着应用内升级后 brew 的 `version` 仍是对的，不会出现 `brew outdated` 报幽灵升级。

`zap` 只有一条：实测启动 + 退出 0.54.2 后，设置、TDLib 数据库 / 文件、日志和 native 库全部落在 `~/Library/Application Support/pixelgram`（`settings.properties`、`tdlib/database/db.sqlite`、`tdlib/files`、`logs`、`natives`），`Preferences` / `Caches` / `HTTPStorages` 都没出现。bundle id 是 `com.pixelgram.desktop`，但数据目录用的是产品名 `pixelgram`，别按 bundle id 猜路径。测试副本与它产生的数据已清掉。

#### quiet-md

本仓第一个「签名本来是好的、是 ZIP 打包方式差点把它弄坏」的 cask，也是第二例把 `auto_updates` 判据落在自研签名更新器上（与 `kanso` 同族）。两类判定都得按**装进去之后**的样子做，不能按 `unzip` 解出来的样子做：上游每个资产都带 `.sha256` 与 `.minisig`，`codesign -dvvv` 有完整三级 `Authority`（`Developer ID Application: hongxia sun (9UXM7M6CX5)`）+ `Notarization Ticket=stapled` + `flags=0x10000(runtime)`，但**用 Info-ZIP `unzip` 直接解 ZIP，`codesign --verify --deep --strict` 会退 1**，报 `a sealed resource is missing or invalid` 并列出 9 个 `file added: .../._*`。原因是打包在 macOS 上没带 `-X`，ZIP 里混进了 `._*` AppleDouble 元数据，解成实体文件就撑破了资源封套。Homebrew 不是这么解的：`cask/download.rb` 用 `merge_xattrs: true`，`UnpackStrategy::Zip` 的 macOS 分支看到 zipinfo 里有 `._` 就改走 `/usr/bin/ditto -x -k`，把元数据折回 xattr —— 真装一次实测 `/Applications/quiet.md.app` 里 `._*` 计数为 0、`--verify --deep --strict` 退 0、`spctl -a -vvv` 打出 `source=Notarized Developer ID`，两片架构各自单独验过。所以归处置 C、没有修复类 Caveats，只在 Caveats 里提醒手动解压要用 Finder / Archive Utility / `ditto`，别用命令行 `unzip`。这条也顺带说明为什么 `maaend` 那种「封套在但内容对不上」的判定门不能只看一种解包结果。

`depends_on macos: :ventura` 两处独立一致：`Info.plist` 的 `LSMinimumSystemVersion` 与两片 Mach-O 的 `LC_BUILD_VERSION minos` 都是 13.0（SDK 26.5），`audit_min_os` 读 plist 拿到同一个值，`brew audit --strict --online hibernalglow/tap/quiet-md` 退 0。产物是 arm64 / x86_64 双 ZIP，用 `arch arm: "arm64", intel: "x86_64"` 插值进文件名即可，不必写 `on_arm` / `on_intel` 两份；sha256 **四源全等**（每个 ZIP 的 `.sha256` 边车 + release 的 `SHA256SUMS` + GitHub asset `digest` + 本地 `shasum`）。

`auto_updates true` 依旧按「会不会自己换 bundle」判，不是看有没有 Sparkle：包里没有 Sparkle，二进制字符串里能读到 `QUIET_MD_UPDATE_URL`、`https://download.quiet.md/latest`、minisign 验证、`/usr/bin/ditto -x -k`、`quiet.md.app`、`/usr/bin/codesign --deep --verify --strict`、`.quiet.md-update-` / `.quiet.md-old-` 暂存与 `bin/sh -c` 的重启脚本；隔离 HOME 新开一次生成的 `preferences.json` 实测 `auto_update: true`（默认开），且上游明说「Move Quiet.md to the Applications folder first, then update」—— 正好是 brew 装到的位置。设标记后 Caveats 写了自更新完补 `brew upgrade --cask quiet-md` 对齐。

`zap` 有两条，是**在隔离 `HOME` 下启动 + 正常退出**之后定的：应用只建 `~/Documents/Quiet.md`（笔记按 DocxXML 落成 `docs/*.xml`、`assets/`，以及 `settings.json` / `preferences.json` / `index.json` / `format.json`）与 `~/Library/Logs/quiet.md/quiet-md.log`；`Caches` / `HTTPStorages` / saved state / `Containers` 在该 HOME 下全没出现，entitlements 没开 `app-sandbox`（`NSDocumentsFolderUsageDescription` 明写笔记存在「文稿中的 Quiet.md 文件夹」）。**同样的盲区**：`~/Library/Preferences/` 归 cfprefsd 按真实用户管，隔离 `HOME` 看不见它，本机真跑一次后 `~/Library/Preferences/com.s1dashu.quietmd.plist` 确实落地（只有 macOS 的 `NSAutoFillHeuristicControllerEnabled = false`），所以连它一起列进 `zap`。`QUIET_MD_HOME` 可以整体改掉库目录（实测设了之后 log 里 `library` 直接指向该路径）。笔记库是用户内容，按 `lume-app` 那条红线**刻意不进 `zap`**，Caveats 给手删命令。

其余核对：产物名与 tag 都带版本号（`quiet-md-0.1.10-macos-<arch>.zip`），`brew livecheck --cask hibernalglow/tap/quiet-md` 报 `0.1.10 ==> 0.1.10`；真装 + `brew uninstall --cask --zap` 实测 app 落到 `/Applications/quiet.md.app`、卸载干净。主程序 `quiet_md --help` 不输出任何东西、直接开 GUI，所以没有 `binary`。

#### rawviewer

把「沙箱里缓存目录名不等于 bundle id」这条推到了极端：全程只留下两个路径。容器 `~/Library/Containers/com.example.rawviewer/` 在启动时创建；从启动 → 打开一张图 → 正常退出一路看着，`Data/Library/Caches/` 里只有 `flutter_engine`，`Data/Library/Preferences/com.example.rawviewer.plist` 真实写入（`shared_preferences` 的 `flutter.*` 键）—— 而 `path_provider` 虽然挂在依赖里，`Caches/<bundle id>` 和 `Application Support/<bundle id>` **一次都没出现**，HTTPStorages / WebKit / saved state 也没有。所以 `zap` 只有两条，比按惯例写的五条少三条 —— 多出来的那三条正是同一类被实测推翻的形状。顺带一条隐私向的观察：plist 里 `flutter.recent_open_items` 存的是**用户照片的真实完整路径**（还有 `NSNavLastRootDirectory`），`--zap` 会把它一起清掉。

上游缺陷与判定：bundle id 停在 Flutter 占位值 `com.example.rawviewer`（和 `reinplayer` 的 `com.example.reinPlayer` 同一类），容器目录与文件关联全挂在它上面，值得去开 issue；签名是 ad-hoc、未公证，但 `Contents/_CodeSignature` 在、`--verify --deep --strict` 退 0 → 属清 quarantine 那一类，**不进** LaunchAgent 列表。`auto_updates` 没设的依据：`lib/core/update_checker.dart` 只 `GET api.github.com/repos/stmtc233/rawviewer/releases/latest`（10 秒超时，fetcher 可注入便于测试），整个文件没有下载 / 安装 / `Process` 调用 —— 连提示模型都算不上，只是告知有新版本。

#### reinplayer

是 ad-hoc 签名，但签名本身自洽，不算「损坏」类缺陷。它是 Flutter 应用（带 FlutterMacOS / media_kit / mpv 等 30+ 框架），`codesign -v` 与 `codesign --verify --deep --strict` 都对全包退 0、`Contents/_CodeSignature` 存在 —— 但它**不进 LaunchAgent 的 `WatchPaths` / `DEFAULT_APPS`**（那个列表只收「启动前必须重签」的坏签名 cask），因为 LaunchAgent 的判定门是 `codesign --verify --deep --strict`、而 reinplayer 这个门能过，修了也修不到 quarantine。真正的坑有两层：上游 `CFBundleIdentifier` 没改、停留在占位 `com.example.reinPlayer`；且整体 ad-hoc（无 Developer ID、未公证），而 Homebrew 装完会给 `.app` 打上 `com.apple.quarantine`（实测 `/Applications/rein_player.app` 装完确实带着）。quarantine + 无 Developer ID → 首次启动被 Gatekeeper 拦「无法验证的开发者」。Caveats 里给了 `xattr -dr com.apple.quarantine` 清隔离属性（或更省事：右键 → 打开 一次加入用户豁免；需要的话再 `codesign --force --deep --sign -` 重签），不设 `auto_updates`（ad-hoc 自更新不可靠，让 Homebrew 当升级渠道）。

#### splayer-next

没有设 `auto_updates true`，这是刻意的。上游确实带了 `electron-updater`（`app-update.yml` 指向自己的 GitHub Release），但发布的 macOS 包是 **adhoc 签名、没有 Developer ID**（`codesign -dv` 显示 `Signature=adhoc`、`TeamIdentifier=not set`）。未签名的 macOS 应用自更新不可靠，而且一旦标了 `auto_updates true`，`brew outdated` 就不再上报该 cask —— 等于把 tap 唯一的升级提醒也关掉了。所以这里让 Homebrew 作为升级渠道（`brew upgrade --cask splayer-next`）。

签名属处置 A（声明有密封资源却没有 `Contents/_CodeSignature`），装完必须重签名，已加进 LaunchAgent 的 `WatchPaths` 与 `DEFAULT_APPS`。

#### status-trio

本 tap 第一个写 `auto_updates true` 的 cask，判据要跟前面几条对齐清楚。前面 netcatty / ztools / clipp 都**没**设，依据是「应用不会绕过 Homebrew 把自己换掉」：它们的 `electron-updater` 都是 `autoDownload = false` + `autoInstallOnAppQuit = false`，走到最后一步是把挂载好的安装窗丢给你、由人拖进 `/Applications`，等同手动安装。Status Trio 不一样，它带的是完整 Sparkle 2（`SUFeedURL` 指向仓库里的 `appcast.xml`、`SUPublicEDKey` 有值、`SUEnableInstallerLauncherService` 开着），用户在更新窗点一下 Install Update 就是**原地替换 bundle**：那时 tap 里的 `version` 还指着旧号，`brew outdated` 会一直报一个已经装不存在的升级。所以判据是同一句 —— **会不会自己换掉 bundle** —— 只是这里的答案是「会」，于是设标记、并在 Caveats 里写清副作用：设了 `auto_updates` 之后 brew 不再提醒升级，应用自己升过一轮后要跑 `brew upgrade --cask status-trio` 把元数据对齐，或者干脆在设置里关掉更新检查。

其余都按老规矩验过：两片 `minos` 都是 15.0、与 `LSMinimumSystemVersion` 一致（`depends_on macos: :sequoia`，`audit_min_os` 不会挑刺）；sha256 三重对照（上游随包发的 `.dmg.sha256` + GitHub asset digest + 本地 `shasum`）；签名 ad-hoc 但自洽（`_CodeSignature` 在、strict verify 退 0）→ 清 quarantine 那一类，不进 LaunchAgent。`zap` 两条是**启动 + 退出之后**才成立的：运行期间 `~/Library/Preferences/` 一个文件都不出现（cfprefsd 攒着），退出才落 `com.lingsmbp.StatusTrio.plist`，里面同时有应用设置和 Sparkle 的 `SUHasLaunchedBefore` —— 也就是说 **Sparkle 的偏好写在应用自己的域里**，我先前按惯例加的 `org.sparkle-project.Sparkle.plist` 是个不存在的猜测，已删。上游文档另外给了两条边界值得记：它不读也不存 Wi-Fi 密码（macOS 没有用已存密码连接的公开 API），也不为「立即充满」写 SMC 或塞特权 helper。

#### tomato

上游只有 arm64 一片 DMG（`tomato-v2.0.1-arm64.dmg`），没有 x86_64，于是 `depends_on arch: :arm64`、URL 写死架构。`Info.plist` 的 `LSMinimumSystemVersion` 写 10.13，但主 Mach-O 的 `minos` 是 11.0；11.0 正好是 Homebrew 自己的支持下限，写 `depends_on macos: :big_sur` 会被判 redundant，所以这里写 `depends_on :macos`。还有一处上游自相矛盾：release tag 是 `v2.0.1`，bundle 里的 `CFBundleShortVersionString` 却是 `2.0.40`；cask 的 `version` 跟 tag 走，`livecheck` 用 `strategy :github_latest` 读 tag，别改成 2.0.40。

sha256 两源全等：GitHub asset 的 `digest` 与本地 `shasum -a 256` 都是 `4c2835ed…`（这个 release 没有随包发校验文件）。签名 ad-hoc、无 Developer ID（`codesign -dvvv` 里 `Signature=adhoc` / `TeamIdentifier=not set`，`--verify --deep --strict` 退 0，`spctl -a -vvv` 无 `source=Notarized Developer ID`）→ 处置 B，caveats 给清 quarantine 的命令。bundle 里没有 Sparkle / 更新器，不设 `auto_updates`。DMG 带 GPL 许可协议，Homebrew 的 `UnpackStrategy::Dmg` 会绕过，不需要额外处理。

`zap` 只有一条：实测启动 + 退出 2.0.1 后只新建了 `~/Library/Application Support/org.nsh07.pomodoro`（Room 数据库 `databases/app_database*`），`Preferences` / `Caches` / `HTTPStorages` 全都没出现，所以不列推测路径。测试用的副本与它产生的数据已清掉。

#### ztools

签名也是正常的，`auto_updates` 同样按上面这条判断没设。`spctl -a` 判 `accepted / source=Notarized Developer ID`（`Developer ID Application: Zhengzhou Zhongsen Yunke Information Technology Co., Ltd. (4S4HH8375U)`），`codesign --verify --deep --strict` 退 0，所以不进 Caveats 的修复流程、也不进 LaunchAgent 列表。updater 是 `electron-updater` 6.8.9（`updaterCacheDirName: ztools-updater`），但代码里 `autoDownload = false` 且 `autoInstallOnAppQuit = false` —— 和 netcatty 一样的「提示模型」，因此升级渠道留给 Homebrew。`depends_on macos: :monterey` 取自二进制的 `LC_BUILD_VERSION`（`minos 12.0`），与 `Info.plist` 的 `LSMinimumSystemVersion` 恰好一致。Caveats 里只有辅助功能权限这一条：它靠 `uiohook-napi` 监听全局快捷键，未授权时快捷键没有反应（上游文案原话是「需要辅助功能权限来响应快捷键并完成键盘与窗口操作」）。应用自己有引导页，也有「重置辅助功能权限」入口，用于升级后 macOS 留着过期授权记录的情况。

### 通用规则

**Electron 应用的 `zap` 路径用应用名，不是 bundle id。** `netcatty` 的数据在 `~/Library/Application Support/netcatty`（`electron-updater` 的缓存在 `~/Library/Caches/netcatty-updater`）；这是 Electron 的规则 —— `userData` 取 `package.json` 的 `productName`，没有则取 `name`。Netcatty 打包后的 `package.json` 没有 `productName`，所以落成应用名 `netcatty`。对照 Tauri 应用（如同机的 `flclash`）走的是 bundle id，形如 `~/Library/Application Support/com.follow.clash`。**写 `zap` 前先确认走的是哪一套**，否则路径全错：

```sh
# 有 app.asar 就是 Electron 系
ls "/Applications/App.app/Contents/Resources/app.asar"

# Electron：取 package.json 里的 productName（没有就是 name）
npx --yes @electron/asar extract-file "/Applications/App.app/Contents/Resources/app.asar" package.json

# 最稳的验证：把应用跑一次，看它实际建了哪个目录
ls -dt ~/Library/Application\ Support/* ~/Library/Caches/* | head
```

**上面这条规则只对「没改过 `userData`」的 Electron 应用成立。** `ztools` 就是反例：主进程入口一启动就调 `app.setPath("userData", ~/.ztools)`（可用 `ZTOOLS_DATA_ROOT` 覆盖），Chromium 的整套 profile、插件、剪贴板历史、lmdb 索引全落在家目录那个隐藏文件夹里，所以 `~/Library/Caches/ZTools` 这类路径**根本不会出现**（启动并退出后实测：不存在）。`~/Library/Application Support/ZTools` 会建，但是个空目录 —— 那是 Electron 在重定向生效前先算默认路径时留下的，不是老版本升级遗留（本 tap 早先的判断，实测后改掉）。判断方法：在 `app.asar` 里搜 `setPath("userData"`，命中就不能照抄应用名。

> [!WARNING]
> 代价是 `brew uninstall --cask --zap ztools` 会连用户自己装的插件（`~/.ztools/plugins`）和剪贴板历史一起删 —— 这符合 `--zap` 的语义，但想保住插件就别加 `--zap`。同一类取舍的另一个方向见 `lume-app`：那里刻意没把用户的 VM 镜像列进 `zap`。

**Homebrew 会给 cask 产物打上 quarantine。** 实测 `brew install --cask splayer-next` 之后，`/Applications/SPlayer-Next.app` 上带着 `com.apple.quarantine`，首次启动因此要走 Gatekeeper 检查；上面的修复命令顺带清掉它。另外这两个应用都是 ad-hoc 签名（无 Developer ID、未公证），`spctl -a` 会判 `rejected` —— 这是 ad-hoc 的常态，不代表不能用，前提是签名本身自洽。

**`uninstall` / `zap` 用的是安装时留存的定义。** `brew uninstall --cask --zap <name>` 读的是 `Caskroom/<name>/.metadata/<version>/<时间戳>/` 里那份 cask 定义的副本，不是 tap 里的当前文件。所以改完 `zap` 只 `brew style` 是验不到的，要先 `brew reinstall`（或 `install`）让新定义落盘，再 `uninstall --zap` 才会按新列表执行。
