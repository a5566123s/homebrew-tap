# Homebrew tap for A5 OSK

[A5 OSK](https://github.com/a5566123s/A5-OSK) is a mouse-operated floating keyboard for macOS 14+. This tap builds it locally with Apple Command Line Tools.

```sh
brew install a5566123s/tap/a5-osk
a5-osk
```

Run `a5-osk --path` to find the app in Finder and grant Accessibility in System Settings → Privacy & Security. A new build may need fresh permission. Use `a5-osk --version` to check the installed version.

此配方从源码编译，需要 macOS 14 或更高版本和 Apple 命令行工具。使用 `a5-osk` 启动。首次使用请在「系统设置 → 隐私与安全性 → 辅助功能」中为 `a5-osk --path` 指向的应用授权。临时签名版本更新后可能需要重新授权。

Quit A5 OSK before upgrading or uninstalling.

```sh
brew upgrade a5566123s/tap/a5-osk
brew uninstall a5-osk
```

The tap and application use [MITNC-1.0](LICENSE). Section 2 excludes Anthropic and the other parties defined by the license.
