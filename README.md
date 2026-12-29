# Homebrew tap for [A5 OSK](https://github.com/a5566123s/A5-OSK)

The [Homebrew tap](https://github.com/a5566123s/homebrew-tap) installs the prebuilt universal app for macOS 14+ on Apple silicon and Intel. No Swift compilation is needed. Run the second command to launch.

```sh
brew install a5566123s/tap/a5-osk
a5-osk
```

从 1.11.2 开始，Homebrew 直接安装预编译的通用应用，支持 macOS 14 及以上的 Apple 芯片和 Intel Mac。用 `a5-osk` 启动，`a5-osk --path` 查看应用路径。退出旧版后运行 `brew upgrade a5566123s/tap/a5-osk` 更新，或用 `brew uninstall a5-osk` 卸载。

**[1.15.1 · 悬浮球文本宏与触控面板 / Floating macros and touch controls](https://github.com/a5566123s/A5-OSK/releases/tag/v1.15.1)**

点悬浮球的 `</>`，再点「＋ → 文本宏」。选择已有的宏或新建一个，就能在快捷栏点按输入，无需打开主键盘。新面板支持大按钮和翻页，宏可与快捷键混合拖动排序。此版本还修复了 Codex 等编辑器中的文本宏插入问题，并记住「剪贴板」上次打开的标签页。

1.15.0 正式版用户可在「设置 → 关于与更新」点「检查更新」，再点「立即更新」。手动升级请先退出 A5 OSK，运行 `brew update && brew upgrade a5566123s/tap/a5-osk` 后，再运行 `a5-osk`。

Tap `</>` and **＋ → 文本宏** on the launcher to pin or create a macro. The new touch panel uses large buttons and paged navigation. Drag macros alongside shortcuts to reorder them. This release fixes text insertion in Codex and remembers the last clipboard tab across launches.

From 1.15.0, you can upgrade in **设置 → 关于与更新**. For a manual upgrade, quit A5 OSK, run `brew update && brew upgrade a5566123s/tap/a5-osk`, then start the app with `a5-osk`.

**Remote desktop sizing / 平板远程**

Choose 「屏宽 80%」 or 「全宽（平板远程）」 in keyboard settings. The floating launcher and its Vibe Coding toolbar scale independently of the keyboard from 100% to 200%.

点键盘齿轮，在「大小」页可选「屏宽 80%」或「全宽（平板远程）」。右键点悬浮球，在「设置 → 大小 → 悬浮球大小」中单独调整悬浮球和快捷栏的大小。

**Lock screen keyboard / 锁屏键盘联动**

Right-click the menu bar icon and select 设置 → 锁屏与权限 → 锁屏键盘联动 to opt in. Keep A5 OSK running with Accessibility access and the Input menu visible. See the [lock screen guide](https://github.com/a5566123s/A5-OSK/blob/v1.15.0/README.md) before testing.

右键点菜单栏图标，勾选「设置 → 锁屏与权限 → 锁屏键盘联动」。日常锁屏时显示系统辅助功能键盘，解锁时只收起 A5 OSK 打开的键盘。此功能默认关闭。请保留菜单栏的输入法菜单，首次试用时备好其他解锁方式。

**Signing / 更新授权**

The DMG and default Homebrew install use the same fixed, self-signed release identity. **No Apple Developer ID or notarization.** Gatekeeper may block the app. Verify downloads against `SHA256SUMS` in the release. Grant Accessibility on first use or when switching identities. Keeping the same identity normally preserves permission across updates.

DMG 与 Homebrew 默认使用同一份固定自签名应用，用户无需创建密钥。**未使用 Apple Developer ID，也未通过 Apple 公证，系统可能拦截启动。** 首次使用或从临时签名迁移时可能需要授权一次，后续更新通常能沿用。请只运行一个副本。

If you already enabled local signing in 1.11.1, keep using `a5-osk` after upgrades. The launcher will reuse the original local key. To switch back to the release identity, quit the app and run `a5-osk --disable-signing`. A new grant may be required.

如果在 1.11.1 中启用了 `a5-osk --enable-signing`，升级后继续通过 `a5-osk` 启动即可复用原钥匙串身份。执行 `a5-osk --disable-signing` 可改用发布签名，可能需要重新授权。关闭或卸载后保留本机密钥和副本。退出应用后可将 `~/Library/Application Support/A5 OSK/Homebrew` 移到废纸篓，删除该副本。

Quit A5 OSK before upgrading or uninstalling.

```sh
brew upgrade a5566123s/tap/a5-osk
brew uninstall a5-osk
```

The tap and application use [MITNC-1.0](LICENSE). Section 2 excludes Anthropic and the other parties defined by the license.
