# 「清纯·牛大」正式发布版清单（1-Release version）

> **维护者**：清纯·牛大（GitHub: [@zhazhagame](https://github.com/zhazhagame)）  
> **目录用途**：存放经去除开发注释与 Lua 5.1 校验后的**正式发布版插件**，可直接复制到游戏 `Interface\AddOns\` 目录使用。  
> **最后更新**：`2026-12-08`

---

## 一、发布总表

| 序号 | 插件名称 | 目录名 | 发布版本 | 适用游戏版本 | Interface | 发布时间 | 说明 |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| 1 | **小地图收纳盒** | `MinimapDock` | `v1.0` | 时光服 `3.80.2.70522` | `38002, 30405` | `2026-11-30` | 零依赖、去注释精简版，附 `使用说明.txt` 与 `LICENSE.txt` |
| 2 | **小地图收纳盒·无限版** | `MinimapDockF` | `v1.0` | 无限服 `1.60.1` | `16001` | `2026-11-30` | 零依赖、去注释精简版，适配无限服大尺寸小地图圆环 |
| 3 | **团队增益助手** | `RaidBuffCheck` | `v1.0` | 时光服 `3.80.2.70522` | `38002, 30405` | `2026-11-30` | 零依赖、去注释精简版，附 `使用说明.txt` 与 `LICENSE.txt` |
| 4 | **强壮一键宏** | `AutoNiu` | `v1.0` | 时光服 `3.80.2.70522` | `38002, 30405` | `2026-12-08` | 原创三层解耦智能输出循环发布版（9职业12系策略，已完成去注释压缩、加载期字符串加密与完整性校验） |

---

## 二、各项目发布记录

### 1. MinimapDock（小地图收纳盒 · 时光服版）
- **发布目录**：`1-Release version/MinimapDock/`
- **最新版本**：`v1.0`
- **安装路径**：`World of Warcraft\_classic_titan_\Interface\AddOns\MinimapDock\`
- **发布日志**：
  - **`v1.0`（2026-11-30）**：首发正式版，同步发布 GitHub Release `MinimapDock-v1.0.zip`；通过 `luac5.1 -p` 编译检查及 5 项 Lua 5.1 模拟单元测试。

### 2. MinimapDockF（小地图收纳盒 · 无限服专版）
- **发布目录**：`1-Release version/MinimapDockF/`
- **最新版本**：`v1.0`
- **安装路径**：`World of Warcraft\_forever_\Interface\AddOns\MinimapDockF\`
- **发布日志**：
  - **`v1.0`（2026-11-30）**：首发正式版，同步发布 GitHub Release `MinimapDockF-v1.0.zip`；通过 `luac5.1 -p` 编译检查及 5 项 Lua 5.1 模拟单元测试。

### 4. AutoNiu（强壮一键宏 · 时光服版）
- **发布目录**：`1-Release version/AutoNiu/`
- **最新版本**：`v1.0`
- **安装路径**：`World of Warcraft\_classic_titan_\Interface\AddOns\AutoNiu\`
- **发布日志**：
  - **`v1.0`（2026-12-08）**：首发正式版（内置 9 职业 12 系输出循环），通过 1+2+3 安全封装打包、`luac5.1 -p` 全量编译检查及 45 项发布版 Lua 5.1 模拟回归测试。
