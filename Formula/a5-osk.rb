class A5Osk < Formula
  desc "Floating on-screen keyboard with configurable shortcuts for macOS"
  homepage "https://github.com/a5566123s/A5-OSK"
  url "https://github.com/a5566123s/A5-OSK/releases/download/v1.11.1/a5-osk-1.11.1.tar.gz"
  sha256 "83e087863879ccaed2451dda763017cefbcda7552e5ff6e2f74e9d6a8367b07b"
  license "LicenseRef-MITNC-1.0"

  depends_on :macos

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    system "make", "portable"
    libexec.install ".build/portable/A5 OSK.app"
    libexec.install "Tools/homebrew.sh", "Tools/signing.sh"
    (bin/"a5-osk").write <<~SH
      #!/bin/sh
      exec /bin/bash "#{opt_libexec}/homebrew.sh" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run a5-osk to open the keyboard. Use a5-osk --path to locate the app.
      Grant Accessibility access in System Settings > Privacy & Security.
      Optional: quit the app and run a5-osk --enable-signing once to create
      or reuse a local keychain identity. After each upgrade, launch via a5-osk
      to sign the updated copy. Grant Accessibility once to the new path.
      The default ad hoc build may need permission again after an upgrade.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/a5-osk --version").strip
    app = shell_output("#{bin}/a5-osk --path").strip
    assert_path_exists Pathname(app)/"Contents/MacOS/A5 OSK"
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
