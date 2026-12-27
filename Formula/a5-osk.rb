class A5Osk < Formula
  desc "Floating on-screen keyboard with configurable shortcuts for macOS"
  homepage "https://github.com/a5566123s/A5-OSK"
  url "https://github.com/a5566123s/A5-OSK/releases/download/v1.11.0/a5-osk-1.11.0.tar.gz"
  sha256 "df74ec69929044fb649db73646bff112706ed8b29ebcb3a1087ecee3960872d6"
  license "LicenseRef-MITNC-1.0"

  depends_on :macos

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    system "make", "portable"
    libexec.install ".build/portable/A5 OSK.app"
    (bin/"a5-osk").write <<~SH
      #!/bin/sh
      app="#{opt_libexec}/A5 OSK.app"
      case "$1" in
        --path) printf '%s\\n' "$app" ;;
        --version) exec /usr/bin/plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist" ;;
        "") exec /usr/bin/open "$app" ;;
        *) echo 'Usage: a5-osk [--path | --version]' >&2; exit 2 ;;
      esac
    SH
  end

  def caveats
    <<~EOS
      Run a5-osk to open the keyboard. Use a5-osk --path to locate the app.
      Grant Accessibility access in System Settings > Privacy & Security.
      This locally compiled app may need permission again after an upgrade.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/a5-osk --version").strip
    app = shell_output("#{bin}/a5-osk --path").strip
    assert_path_exists Pathname(app)/"Contents/MacOS/A5 OSK"
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
