# Homebrew tap for [A5 OSK](https://github.com/a5566123s/A5-OSK)

The [Homebrew tap](https://github.com/a5566123s/homebrew-tap) installs the prebuilt universal app for macOS 14+ on Apple silicon and Intel. No Swift compilation is needed. Run the second command to launch.

```sh
brew install a5566123s/tap/a5-osk
a5-osk
```

从 1.11.2 开始，Homebrew 直接安装预编译的通用应用，支持 macOS 14 及以上的 Apple 芯片和 Intel Mac。用 `a5-osk` 启动，`a5-osk --path` 查看应用路径。退出旧版后运行 `brew upgrade a5566123s/tap/a5-osk` 更新，或用 `brew uninstall a5-osk` 卸载。

**[1.14.0 · Settings and positioning / 设置与定位](https://github.com/a5566123s/A5-OSK/releases/tag/v1.14.0)**

Hold OSK on the launcher for half a second and release to open Settings. Use the pin to prevent accidental dragging and the keyboard-and-arrow button to return to the bottom center. When moving alone cannot clear a text field, the keyboard can temporarily reduce its height while keeping its width.

长按悬浮球的 OSK 区域约半秒，看到「设置」后松手，即可打开独立设置窗口。点图钉防止误拖，点旁边带下箭头的小键盘回到底部中央。固定后仍能智能避让。空间不足时，键盘会临时降低高度，保留宽度。

**Remote desktop sizing / 平板远程**

Choose 「屏宽 80%」 or 「全宽（平板远程）」 in keyboard settings. The floating launcher and its Vibe Coding toolbar scale independently of the keyboard from 100% to 200%.

点键盘齿轮，在「大小」页可选「屏宽 80%」或「全宽（平板远程）」。右键点悬浮球，在「设置 → 大小 → 悬浮球大小」中单独调整悬浮球和快捷栏的大小。

**Lock screen keyboard / 锁屏键盘联动**

Right-click the menu bar icon and select 设置 → 锁屏与权限 → 锁屏键盘联动 to opt in. Keep A5 OSK running with Accessibility access and the Input menu visible. See the [lock screen guide](https://github.com/a5566123s/A5-OSK/blob/v1.14.0/README.md) before testing.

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
