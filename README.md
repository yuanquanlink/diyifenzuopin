<div align="center">

# 第一份作品 · CRT 卡带篇

[![Play Live](https://img.shields.io/badge/▶%20Play%20Live-GitHub%20Pages-e11d48?style=for-the-badge)](https://yuanquanlink.github.io/diyifenzuopin/)
[![Stars](https://img.shields.io/github/stars/yuanquanlink/diyifenzuopin?style=for-the-badge&color=f59e0b)](https://github.com/yuanquanlink/diyifenzuopin/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge)](LICENSE)

> 一个可直接在线游玩的复古 CRT 桌面与卡带主题浏览器互动叙事作品。「陈可把灯关了。风扇还在转，比他的呼吸响。」

</div>

---

> 「陈可把灯关了。风扇还在转，比他的呼吸响。」

一个可直接在线游玩的复古 CRT 桌面与卡带主题浏览器互动叙事作品。点击屏幕进入复古终端，通过键盘与界面体验一段关于“写下第一份作品”的夜晚。

**[在线试玩 Live Demo](https://yuanquanlink.github.io/diyifenzuopin/)**

## 目录结构

| 路径 | 说明 |
| --- | --- |
| `index.html` | 入口页面（CRT 屏幕、木纹机身与交互提示） |
| `assets/` | 前端构建产物（脚本与样式） |
| `carts/` | 卡带资源 |
| `story/` | 叙事与剧情资源 |
| `tic/` / `vendor/` | 运行时与第三方依赖 |

## 本地预览

直接用任意静态 HTTP 服务器打开根目录即可，例如：

```bash
python -m http.server 8080
```

然后访问 `http://localhost:8080`。

## 《第一份作品》系列

- **本仓库**：[第一份作品（CRT 卡带篇）](https://yuanquanlink.github.io/diyifenzuopin/)
- [第一台电脑 · 1984 Blastar](https://github.com/yuanquanlink/diyifenzuopin-1984)（[试玩](https://yuanquanlink.github.io/diyifenzuopin-1984/)）
- [Facemash 宿舍原型篇](https://github.com/yuanquanlink/diyifenzuopin-facemash)（[试玩](https://yuanquanlink.github.io/diyifenzuopin-facemash/)）

## 开发历程

- [基于 GitHub 提交记录整理的开发历程](docs/development-history.md)
