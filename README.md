# Homebrew tap for A5 OSK

[A5 OSK](https://github.com/a5566123s/A5-OSK) is a mouse-operated floating keyboard for macOS 14+. This tap builds it locally with Apple Command Line Tools.

```sh
brew install a5566123s/tap/a5-osk
a5-osk
```

Run `a5-osk --path` to find the app in Finder and grant Accessibility in System Settings → Privacy & Security. A new build may need fresh permission. Use `a5-osk --version` to check the installed version.

此配方从源码编译，需要 macOS 14 或更高版本和 Apple 命令行工具。使用 `a5-osk` 启动。首次使用请在「系统设置 → 隐私与安全性 → 辅助功能」中为 `a5-osk --path` 指向的应用授权。临时签名版本更新后可能需要重新授权。

## Optional local signing / 可选本机签名

After installing, quit A5 OSK and opt in once. Only enable this for a tap you trust. Each subsequent launch via `a5-osk` checks for a new build and signs it locally when needed.

安装或升级到 1.11.1 及以上版本后，退出 A5 OSK，按需执行一次以下命令。请只对信任的配方启用此功能，后续版本会在启动时自动使用同一个身份签名。

```sh
a5-osk --enable-signing
a5-osk
```

This creates or reuses a non-exportable A5 OSK key in your login keychain. macOS may ask to allow codesign to use the key. Grant Accessibility to the app shown by `a5-osk --path` once. The same Mac normally keeps this grant across upgrades. No key is shared with the publisher. If the original identity is missing, the update stops.

首次在本机登录钥匙串中创建或复用 A5 OSK 专用的不可导出私钥，系统可能会询问是否允许 codesign 使用。私钥不上传。使用 `a5-osk --path` 定位固定副本，在「系统设置 → 隐私与安全性 → 辅助功能」中为它授权一次。以后退出旧版，执行 `brew upgrade a5566123s/tap/a5-osk`，再运行 `a5-osk`，通常可保留权限。不要直接打开 Cellar 里的副本。身份丢失或变化时更新会停止。

Use `a5-osk --disable-signing` to return to the default ad hoc build. Disabling or uninstalling leaves the key, fingerprint and local copy in place. To remove the copy, quit the app and move only `~/Library/Application Support/A5 OSK/Homebrew` to Trash.

运行 `a5-osk --disable-signing` 可恢复默认临时签名模式。关闭或卸载后保留钥匙串身份、指纹和本机副本。要删除此副本，退出应用后将 `~/Library/Application Support/A5 OSK/Homebrew` 移到废纸篓即可。

Quit A5 OSK before upgrading or uninstalling.

```sh
brew upgrade a5566123s/tap/a5-osk
brew uninstall a5-osk
```

The tap and application use [MITNC-1.0](LICENSE). Section 2 excludes Anthropic and the other parties defined by the license.
