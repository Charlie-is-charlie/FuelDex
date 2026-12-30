# <img src="./assets/fueldex.svg" width="44" align="absmiddle" alt=""> FuelDex

**Windows任务栏Codex额度监控（油表）与多API中转站一键切换工具** · Lightweight Windows Tray Quota Monitor & API Relay Switcher for **OpenAI Codex Desktop**

[![Release](https://img.shields.io/github/v/release/Charlie-is-charlie/Fueldex?color=2563EB&label=Release)](https://github.com/Charlie-is-charlie/Fueldex/releases)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11%20x64-0078D6)](#快速上手)
[![Footprint](https://img.shields.io/badge/Footprint-~185%20KB%20%7C%20~8%20MB%20RAM-16A34A)](#设计初衷)
[![License](https://img.shields.io/badge/License-MIT-64748B)](./LICENSE)

[中文文档](#中文) | [English](#english) | [下载最新版 Download v1.2.0](https://github.com/Charlie-is-charlie/Fueldex/releases/latest)

> 将**ChatGPT Plus官方5小时/7天限额监控**、**One-API / New-API / StarPass等第三方API实时余额统计**与**Codex桌面端`config.toml`无损一键切换**整合在同一轻量托盘面板中；支持每通道独立思考档位、上下文窗口与自定义模型目录自动清理、100%–200%高分屏DPI自适应。原生C#单文件`.exe`仅约**185 KB**（内置7尺寸高清图标），静默常驻工作集内存约**8 MB**。
>
> A lightweight Windows tray utility combining **official ChatGPT Plus 5h / 7d quota monitoring**, **real-time balance tracking for One-API / New-API / StarPass and custom relays**, and **one-click safe Codex Desktop `config.toml` switching** (with per-provider reasoning effort, context window, and `model_catalog_json` management plus 100%–200% HiDPI scaling). Native single-file `.exe` (~**185 KB** with 7-size HD icon), ~**8 MB** idle working-set RAM.

![FuelDex Preview](./assets/preview.svg)

---

## 中文

轻量级、原生单文件Windows系统托盘Codex“油表”与多API通道切换工具，专为同时使用**ChatGPT Plus官方账号**与**第三方API中转站**运行OpenAI Codex桌面端的用户设计。

### 设计初衷

在Windows下并行使用ChatGPT Plus官方账号与多个第三方API中转站运行Codex桌面端时，常会遇到以下几类高频摩擦：

1. **切换通道步骤繁琐**：每次切换都需要手动编辑`config.toml`、结束后台`ChatGPT.exe`及辅助进程后再重新启动；若切换至Gemini等第三方模型，还需额外增删`model_reasoning_effort`、`model_context_window`和`model_catalog_json`等顶层参数，避免不同通道互相污染。
2. **多通道剩余额度分散**：ChatGPT Plus的5小时窗口、7天周限额与各第三方中转站的剩余余额分布在各自后台，难以集中掌握。
3. **希望后台常驻足够轻量**：FuelDex基于原生C#与Windows内置.NET Framework编写，无第三方运行库依赖；编译产物仅约**185 KB**（含7尺寸高清图标），静默常驻任务管理器工作集内存约**8 MB**（私有提交内存约**30 MB**）。

### 主要功能

![FuelDex Settings & Architecture](./assets/settings-and-specs.svg)

- **动态环形油表托盘图标**：常驻任务栏右下角（采用石墨黑金属底座与琥珀金/分通道主题色油表设计），外圈进度弧线与指针实时反映当前生效通道的剩余额度比例。
- **ChatGPT Plus官方额度监控**：通过官方本地`codex app-server`接口读取5小时窗口、7天周限额、重置倒计时与免费重置次数，不读取原始登录凭证。
- **通用第三方API通道管理**：在设置面板自由新增、编辑或删除任意第三方服务商，不绑定特定平台。内置多协议自动识别：
  - **One-API / New-API标准余额接口**（`GET /api/usage/token`）
  - **OpenAI标准账单接口**（`GET /v1/dashboard/billing/subscription`与`/usage`）
  - **StarPass实时余额协议**（自动解析`GET /v1/usage`中的`assets.dedicated_points`与`general_points`，按当前默认模型优先匹配专属池真实余额）
  - **本地预算记录**：针对仅返回Token统计而不返回余额的通道，可填入初始额度与每百万Token单价（输入、缓存读取、输出），由本地自动估算剩余额度并绘制进度条。
- **一键安全切换Codex桌面端**：自动结束`ChatGPT.exe`及相关辅助进程、备份`config.toml`、更新默认`model_provider`并重启桌面端：
  - **每通道独立模型参数与自动清理**：支持为每个通道分别配置默认模型、**思考档位（`model_reasoning_effort`）**、**上下文窗口（`model_context_window`）**与**自定义模型目录（`model_catalog_json`）**，切换通道时自动清理旧参数并按需写入；
  - **切换前确认弹窗**：自动检测Codex桌面端是否正在运行并提醒检查进行中的任务（可在设置中随时开关）；
  - **绝不修改`auth.json`**：切回Plus账号时无需重新登录；完整保留所有`[model_providers.*]`定义，历史对话不会显示“模型提供商不可用”。
- **高分屏DPI自适应与可定制交互**：
  - **100%–200%高分屏自适应**：自动读取系统DPI缩放系数，主油表面板、设置窗口与切换确认弹窗全部等比缩放，在2K/4K高分屏笔记本上不重叠、不裁切；
  - **4套主题与完整中英双语**：内置银白极简（Silver）、石墨暗黑（Dark）、午夜海蓝（Navy）、暖纸护眼（Paper），支持简体中文与English实时切换；
  - **面板自由拖动与全局快捷键**：拖动顶部或底部即可自定义停靠位置并自动记忆（双击标题或托盘右键可重置）；支持全局快捷键（默认`Ctrl + Alt + F`）随时呼出或隐藏面板；
  - **自定义指标与低油量预警**：内置8款常用字体并支持字号联动缩放，卡片底部指标可按需勾选，支持低余额与低剩余比例系统托盘提醒。

### 托盘菜单与交互一览

| 交互入口 | 触发方式 | 作用说明 |
| --- | --- | --- |
| 打开/隐藏主面板 | 左键点击托盘图标 / `Ctrl + Alt + F` | 随时全局呼出或收起油表面板 |
| 自定义停靠位置 | 按住面板顶部标题或底部状态栏拖动 | 自动记住屏幕位置（多屏断开自动回退主屏右下角） |
| 重置面板位置 | 双击左上角`FuelDex`标题 / 托盘右键菜单 | 一键恢复至主屏右下角默认位置 |
| 切换供油通道 | 点击卡片右侧`切换`按钮 / 托盘右键菜单 | 确认后自动备份`config.toml`并重启Codex桌面端 |
| 刷新间隔与测油 | 点击顶部`5m ▾`或`↻`按钮 | 调整自动轮询周期或立即手动刷新所有通道额度 |
| 设置窗口 | 点击右上角`⚙` / 托盘右键菜单 | 配置主题语言、快捷键、显示指标与API油路接口 |

### 快速上手

#### 环境要求
- Windows 10 / 11 x64（系统自带.NET Framework 4.x，无需安装额外运行库）
- 如需监控ChatGPT Plus的5小时与7天额度，请确保本机已安装官方Codex CLI（`npm install -g @openai/codex`）并完成Plus账号登录

#### 方式一：直接下载运行（推荐）
1. 前往[Releases](https://github.com/Charlie-is-charlie/Fueldex/releases)下载最新版本的`FuelDex.exe`，双击即可运行。
2. 启动后任务栏右下角出现石墨黑金属底座的动态环形油表图标；左键点击或按`Ctrl + Alt + F`打开主面板，右键点击打开快捷菜单。
3. 首次启动会自动导入本机`%USERPROFILE%\.codex\config.toml`中已有的第三方通道；也可随时通过右上角**`⚙` → `油路接口`**新增或管理。

#### 方式二：从源码自行编译
无需安装Visual Studio或额外.NET SDK，使用Windows系统自带的`csc.exe`即可编译：

```powershell
git clone https://github.com/Charlie-is-charlie/Fueldex.git
cd Fueldex
.\build.ps1
```

编译完成后会在项目根目录生成独立的`FuelDex.exe`。

### 隐私与安全说明
- 所有配置与API Key仅保存在本机的`%USERPROFILE%\.codex\fueldex-settings.json`与`config.toml`中，**不会上传至任何第三方服务器**。
- 源码中不包含任何硬编码密钥；额度查询仅向用户自行配置的API端点及本机官方`codex`进程发起只读请求。

---

## English

A lightweight, single-file native Windows system-tray "fuel gauge" and multi-provider switcher for **OpenAI Codex Desktop**, built for users combining an official **ChatGPT Plus** account with **third-party API relays**.

### Motivation

When running OpenAI Codex Desktop across both ChatGPT Plus and third-party API relays on Windows, three daily friction points stand out:

1. **Tedious provider switching**: Switching channels manually requires editing `config.toml`, terminating `ChatGPT.exe` and helper processes, and relaunching—plus adding or cleaning up model-specific top-level fields (`model_reasoning_effort`, `model_context_window`, `model_catalog_json`) when switching to non-GPT models like Gemini.
2. **Fragmented quota visibility**: ChatGPT Plus 5-hour / 7-day windows and third-party relay balances live in separate web dashboards.
3. **Minimal background footprint**: Built with native C# and the Windows built-in .NET Framework with zero external dependencies, `FuelDex.exe` is ~**185 KB** on disk (including a 7-size HD icon) and ~**8 MB** working-set RAM (~**30 MB** private memory) while idling in the tray.

### Key Features

- **Dynamic Fuel-Ring Tray Icon**: Sits in the Windows taskbar (graphite-metal squircle with live arc and needle), dynamically reflecting the remaining quota percentage and color of the active provider.
- **Official ChatGPT Plus Quota Monitoring**: Queries 5-hour window, 7-day weekly limit, reset countdowns, and free reset credits locally via the official `codex app-server` interface without reading raw credentials.
- **Universal API Provider Manager**: Add, edit, or remove any third-party API provider with automatic protocol detection:
  - **One-API / New-API token balance** (`GET /api/usage/token`)
  - **OpenAI-compatible billing endpoints** (`GET /v1/dashboard/billing/subscription` & `/usage`)
  - **StarPass real-time balance (`assets`)**: Parses `assets.dedicated_points` (matched to the provider's default model) and `assets.general_points` directly from `GET /v1/usage` without local estimation.
  - **Local Budget Tracking**: For relays returning only token counts, enter an initial budget and per-million token rates (Input, Cache Hit, Output) to estimate remaining balance and render a fuel bar.
- **One-Click Safe Codex Desktop Switching**: Cleanly terminates `ChatGPT.exe` and helper processes, backs up `config.toml`, updates `model_provider`, and relaunches Codex Desktop:
  - **Per-Provider Advanced Parameters**: Configure `DefaultModel`, `model_reasoning_effort`, `model_context_window`, and `model_catalog_json` per provider; automatically cleaned when switching back to Plus or other providers.
  - **Pre-Switch Confirmation Dialog**: Detects whether Codex Desktop is running and reminds you to check active tasks (toggleable in Settings).
  - **Never modifies `auth.json`**: Switching back to ChatGPT Plus requires no re-login, and all `[model_providers.*]` definitions remain intact so existing threads never break.
- **HiDPI Auto-Scaling & Customizable UI**:
  - **100%–200% HiDPI Support**: Automatically scales the dashboard, settings window, and confirmation dialog by system DPI (`FuelHelper.DpiScale`), eliminating clipping and overlap on high-DPI laptops.
  - **4 Built-in Themes & Full Bilingual UI**: Silver Light, Graphite Dark, Midnight Navy, and Warm Paper; full Chinese / English interface switching.
  - **Draggable Dashboard & Global Hotkey**: Drag the header or footer to place the dashboard anywhere with automatic position persistence (double-click the title or use the tray menu to reset); toggle globally via a customizable hotkey (default `Ctrl + Alt + F`).
  - **Flexible Metrics & Alerts**: 8 built-in fonts with linked window scaling, toggleable card metrics, and customizable low-balance / low-fuel tray notifications.

### Tray Menu & Controls

| Action | Trigger | Description |
| --- | --- | --- |
| Show / Hide Dashboard | Left-click tray icon / `Ctrl + Alt + F` | Toggle dashboard visibility globally |
| Move Dashboard | Drag header or footer bar | Persists custom screen position (auto-resets if monitor disconnects) |
| Reset Position | Double-click `FuelDex` title / Tray menu | Dock dashboard back to primary screen bottom-right |
| Switch Provider | Click `Use` on any card / Tray menu | Backs up `config.toml`, updates active channel, and relaunches Codex Desktop |
| Refresh & Interval | Click `5m ▾` or `↻` in header | Change polling interval or force an immediate quota refresh |
| Settings | Click `⚙` in header / Tray menu | Configure themes, language, hotkey, metrics, and API providers |

### Quick Start

#### Requirements
- Windows 10 / 11 x64 (built-in .NET Framework 4.x; zero external runtime installs)
- To monitor official ChatGPT Plus 5h / 7d quotas, install the official Codex CLI (`npm install -g @openai/codex`) and sign in with your Plus account.

#### Option 1: Direct Download (Recommended)
1. Download the latest `FuelDex.exe` from [Releases](https://github.com/Charlie-is-charlie/Fueldex/releases) and double-click to launch.
2. Click the dynamic fuel-ring tray icon (or press `Ctrl + Alt + F`) to open the dashboard, or right-click for the quick menu.
3. On first launch, FuelDex automatically imports existing custom providers from `%USERPROFILE%\.codex\config.toml`. Manage providers anytime via **`⚙` → `API Providers`**.

#### Option 2: Build from Source
No Visual Studio or external .NET SDK required—uses the Windows built-in `csc.exe`:

```powershell
git clone https://github.com/Charlie-is-charlie/Fueldex.git
cd Fueldex
.\build.ps1
```

This generates a standalone `FuelDex.exe` in the repository root.

### Privacy & Security
- All settings and API keys stay locally in `%USERPROFILE%\.codex\fueldex-settings.json` and `config.toml` and are **never uploaded to any third-party server**.
- Zero hardcoded keys exist in the repository; quota checks only send read-only requests to your configured API endpoints and the local official `codex` process.

---

## License

[MIT License](./LICENSE) © 2026 [Charlie](https://github.com/Charlie-is-charlie)
