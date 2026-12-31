# 彼岸桌面壁纸浏览器 · NetBianWallpaper

一个 Windows 桌面壁纸浏览器，界面采用 **WinUI 3 / Fluent 风格**，数据来源于 [彼岸图网](https://www.netbian.com)。支持分类浏览、搜索、大图预览、一键下载与设为桌面壁纸，并提供磨砂玻璃、自动配色、定时切换等个性化能力。

<p align="left">
  <a href="https://github.com/jman-test/NetBianWallpaper/releases"><img src="https://img.shields.io/github/v/release/jman-test/NetBianWallpaper?style=flat-square&label=Release&color=blue" alt="release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/jman-test/NetBianWallpaper?style=flat-square&color=green" alt="license"></a>
  <a href="https://github.com/jman-test/NetBianWallpaper"><img src="https://img.shields.io/github/stars/jman-test/NetBianWallpaper?style=flat-square&color=yellow" alt="stars"></a>
  <img src="https://img.shields.io/badge/Platform-Windows-0078D6?style=flat-square" alt="platform">
  <img src="https://img.shields.io/badge/Python-3.9%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="python">
</p>

> 版本：V1.0.5 ｜ 作者：你的大大大魔头 ｜ 数据来源：彼岸图网（鸣谢）

---

## 🖼 界面预览

| 主界面（壁纸浏览） | 设置页 |
|---|---|
| ![主界面](screenshots/home.png) | ![设置页](screenshots/settings.png) |

---

## ✨ 功能特性

- 🖼 **分类浏览 + 分页 + 搜索**：内置 19 个分类（动漫、游戏、风景、美女、动物、花卉……），支持关键字搜索。
- 🔍 **大图预览**：滚轮缩放、拖拽平移、适应窗口 / 原始大小 / 最大化一键切换。
- 💾 **下载 / 设为壁纸**：壁纸一键保存到本地，或直接设置为 Windows 桌面壁纸。
- ⏰ **定时切换壁纸**：按自定义时间间隔自动更换桌面壁纸。
- 🪟 **磨砂玻璃主题**：抓取当前壁纸做高斯模糊 + 半透明蒙版，模糊强度（5~100）与不透明度（20~100%）均可调。
- 🎨 **跟随壁纸自动配色**：自动提取壁纸主色调，驱动窗口强调色与玻璃色。
- 🌗 **深浅主题 + 定时切换**：支持手动切换，也支持自定义时间段或按日出日落自动切换（内置 NOAA 简化算法，无需联网）。
- 📌 **系统托盘**：支持最小化到托盘，后台静默运行。
- 🔒 **单实例运行**：避免重复启动多个实例。

---

## 🛠 技术栈

| 模块 | 说明 |
|---|---|
| [PySide6](https://pypi.org/project/PySide6/) | Qt for Python 界面框架 |
| [PySide6-Fluent-Widgets](https://pypi.org/project/PySide6-Fluent-Widgets/) | Fluent / WinUI 风格组件库（qfluentwidgets） |
| [requests](https://pypi.org/project/requests/) / [curl_cffi](https://pypi.org/project/curl-cffi/) | 网络请求（curl_cffi 可模拟浏览器 TLS 指纹，降低被 WAF 拦截概率，可选） |
| [Pillow](https://pypi.org/project/Pillow/) | 图像处理（磨砂玻璃高斯模糊、主题色提取） |

> 目标平台：**Windows**（设壁纸、玻璃效果依赖 Win32 API）。

---

## 🚀 快速开始

### 环境要求

- Windows 10 / 11
- Python 3.9+

### 安装依赖

```bash
pip install PySide6 PySide6-Fluent-Widgets Pillow requests
# 可选：更稳的 TLS 指纹模拟
pip install curl_cffi
```

### 运行

```bash
python wallpaper.py
```

> 启动后添加 `--settings` 参数可直接跳转到设置页：`python wallpaper.py --settings`

---

## 💾 下载安装

到 [Releases](https://github.com/jman-test/NetBianWallpaper/releases) 下载最新安装包 `NetBianWallpaper-Setup-x.y.z.exe`：

- 安装向导可**自选安装目录**（默认 `%LOCALAPPDATA%\Programs\NetBianWallpaper`，无需管理员权限）；
- 安装完成即在安装目录生成 `cache\`（壁纸缓存）、`config\settings.json`（配置文件），并创建开始菜单 / 桌面快捷方式；
- 卸载时自动清理 `cache\`、`config\` 与快捷方式；
- 若从旧版升级，原来的设置会自动迁移到 `config\settings.json`；
- 程序内「设置 → 软件更新」检测到新版本时，可点「下载并安装」自动下载最新安装包并启动安装向导（下载到系统临时目录，失败时退回浏览器下载）。

> 也可以直接下载便携版 `NetBianWallpaper.exe` 双击运行，程序会在所在目录生成 `cache\` 与 `config\settings.json`。

---

## 📦 打包为 EXE

项目使用 [PyInstaller](https://pyinstaller.org/) 打包为单文件 Windows 可执行程序，再用 [Inno Setup](https://jrsoftware.org/isinfo.php) 生成安装包：

```bash
pip install pyinstaller
pyinstaller NetBianWallpaper.spec --noconfirm --clean
# 生成安装包（需安装 Inno Setup 6，ISCC.exe 在 PATH 中或改用完整路径）
ISCC.exe installer\NetBianWallpaper.iss
```

打包产物：
- `dist/NetBianWallpaper.exe`（便携版）
- `dist/NetBianWallpaper-Setup-x.y.z.exe`（安装包，安装脚本见 `installer/NetBianWallpaper.iss`）

---

## 📁 目录结构

```
NetBianWallpaper/
├── wallpaper.py              # 主程序入口（界面 + 业务逻辑）
├── app_icon.py               # 应用图标模块（内嵌 PNG）
├── NetBianWallpaper.spec     # PyInstaller 打包配置
├── app.ico                   # 可执行文件图标（多尺寸）
├── installer/
│   ├── NetBianWallpaper.iss  # Inno Setup 安装脚本
│   └── default_settings.json # 安装时写入的默认配置
└── dist/
    ├── NetBianWallpaper.exe              # 便携版
    └── NetBianWallpaper-Setup-x.y.z.exe  # 安装包
```

---

## 🤝 支持与贡献

如果你喜欢这个项目，欢迎：

- ⭐ 点一个 **Star**，让更多人看到它；
- 🐛 通过 [Issue](https://github.com/jman-test/NetBianWallpaper/issues) 反馈问题或提建议；
- 🛠 提交 [Pull Request](https://github.com/jman-test/NetBianWallpaper/pulls) 贡献代码。

详细的贡献流程、环境搭建与版本发布规范见 [CONTRIBUTING.md](CONTRIBUTING.md)。

---

## ⚠️ 免责声明

本项目仅供学习与交流使用。所有壁纸内容均来源于 [彼岸图网](https://www.netbian.com)，其版权归原作者及彼岸图网所有。请勿将获取的壁纸用于商业用途；如需商用，请联系版权方获取授权。

---

## 📄 许可证

代码采用 [MIT License](LICENSE) 开源。壁纸内容版权不包含在本许可证范围内。
