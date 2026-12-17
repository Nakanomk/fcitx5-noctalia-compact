# Noctalia Compact · Fcitx 5

A compact, macOS-inspired candidate panel for **Fcitx 5 Classic UI**. Use the included light and dark themes on their own, or let Noctalia recolor the panel with your wallpaper.

一个给 **Fcitx 5 经典用户界面** 做的紧凑候选框。圆角、细描边、内缩高亮和翻页箭头。可以独立用，也可以跟随 Noctalia 壁纸取色。

| Light · 浅色 | Dark · 深色 |
| :---: | :---: |
| ![Light candidate panel](previews/light.png) | ![Dark candidate panel](previews/dark.png) |

Real `nihao` screenshots from Fcitx 5 + Rime (Wanxiang). The input engine controls the candidates and page size. No fonts, dictionaries or Rime configuration are bundled.

截图来自 Fcitx 5 + Rime 万象拼音，输入 `nihao`。主题不依赖万象，不修改字体、词库、按键或候选数量。

## Install · 安装

From the repository root, choose **one** option. Run as your own user, without `sudo`. The installer copies the theme files; it does not overwrite `classicui.conf`.

在仓库根目录任选一种安装方式。无需 `sudo`，安装脚本不会改写你的输入法设置。

### A. Standalone · 独立主题

```sh
./install.sh
```

No Noctalia or renderer required. You can also copy either folder from [`themes/`](themes/) to `${XDG_DATA_HOME:-$HOME/.local/share}/fcitx5/themes/`.

无需安装 Noctalia 或渲染工具。也可以把 `themes/` 中喜欢的主题目录整个复制到 `~/.local/share/fcitx5/themes/`。

### B. Wallpaper sync · 跟随壁纸

Requires Noctalia 5 with [user templates](https://docs.noctalia.dev/noctalia/theming/app-theming/#user-templates) and `rsvg-convert` (`librsvg` on Arch, `librsvg2-bin` on Debian/Ubuntu). **Disable the community Fcitx5 template first**: its activation hook selects a different theme.

需要支持用户模板的 Noctalia 5 和 `rsvg-convert`。**先在 Noctalia 中关闭社区模板 Fcitx5**，否则它会把主题切回 `noctalia`。

```sh
./install.sh --noctalia
```

Noctalia watches `~/.config/noctalia/fcitx5-compact.toml`. On palette changes, the hook renders four transparent PNGs from the SVG sources, publishes `theme.conf` last, then reloads only Classic UI via `busctl` if available. To reapply **all** enabled templates manually, run `noctalia msg templates-apply`.

Noctalia 自动加载本地模板。换色时先生成四张透明 PNG，最后更新 `theme.conf`，有 `busctl` 时只热加载经典用户界面。需要手动刷新时，`noctalia msg templates-apply` 会重新应用**所有**已启用的模板。

## Select the theme · 启用

Open **Fcitx 5 Configuration → Addons → Classic User Interface**. Uncheck **Vertical Candidate List** and select the themes below. If an engine forces its own layout, its setting wins.

进入 **Fcitx 5 配置 → 附加组件 → 经典用户界面**，取消勾选「垂直候选列表」，按下表选主题。如果输入引擎强制指定方向，以引擎为准。

| Mode · 安装方式 | Theme · 主题 | Dark Theme · 深色主题 |
| --- | --- | --- |
| Standalone · 独立 | Noctalia Compact Light | Noctalia Compact Dark |
| Wallpaper sync · 壁纸取色 | Noctalia Compact | Noctalia Compact |

For standalone automatic switching, enable **Follow system light/dark color scheme**. If your desktop does not report a color scheme, select the desired variant as the main theme.

独立版需要勾选「跟随系统明暗配色」才能自动切换。如果桌面没有提供深浅色信息，直接把喜欢的版本选作主主题即可。

## Qt, Wayland & Flatpak

Some [Wayland clients draw their own panel](https://fcitx-im.org/wiki/Theme_Customization). PNGs avoid a dependency on a bundled Qt SVG plugin. If only one app looks different, check whether its sandbox can read `fcitx5/conf/classicui.conf` under its config root and the selected `fcitx5/themes/<id>/` under its data root. A desktop-managed Kimpanel does not use this skin.

部分 Wayland 应用自行绘制候选框。这里用 PNG 避免依赖客户端自带的 SVG 插件。如果只有微信等个别应用不生效，检查沙盒内能否读取配置和对应主题目录。无需共享整个家目录。桌面接管的 Kimpanel 不使用此皮肤。

## Remove · 卸载

Switch to another theme first. For wallpaper sync, remove `~/.config/noctalia/fcitx5-compact.toml` before removing `~/.config/noctalia/templates/fcitx5-compact/` and `~/.cache/noctalia/fcitx5-compact/`. Under `~/.local/share/fcitx5/themes/`, remove only the variants you installed: `noctalia-compact`, `noctalia-compact-light`, `noctalia-compact-dark`. Custom XDG paths take precedence.

先切回其他主题。动态版先移除上述 TOML，再移除对应模板目录、缓存和 `noctalia-compact`；独立版只需删除两个带 `-light`、`-dark` 后缀的主题目录。路径遵循 XDG 设置。

## Artwork · 修改样式

Edit the [SVGs and nine-slice settings](noctalia/templates/fcitx5-compact/) together. To rebuild both standalone variants from a local picture, run `./build-presets.sh /path/to/wallpaper.png` with Noctalia and `rsvg-convert` installed. This writes to `themes/`, not the live desktop.

修改 SVG 圆角时要同步调整[九宫格边距](https://fcitx-im.org/wiki/Fcitx_5_Theme)。用上面的命令可从本地图片重新生成两套独立主题，输出到仓库内的 `themes/`，不会切换当前壁纸。

[MIT](LICENSE)
