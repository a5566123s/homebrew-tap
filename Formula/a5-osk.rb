class A5Osk < Formula
  desc "Floating on-screen keyboard with configurable shortcuts for macOS"
  homepage "https://github.com/a5566123s/A5-OSK"
  url "https://github.com/a5566123s/A5-OSK/releases/download/v1.11.2/a5-osk-1.11.2-macos-universal.tar.gz"
  version "1.11.2"
  sha256 "961efdfcded34f419651cf4476587aaacfae2401e1ecd614b96eadb69c1a6a3d"
  license "LicenseRef-MITNC-1.0"

  depends_on :macos

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    system "/usr/bin/codesign", "--verify", "--strict", "--all-architectures",
           '-R=identifier "local.a5osk.keyboard" and certificate leaf = H"E4CF28A9024E87E3A67FB766BE3B7CD7E4AF2C39"', "A5 OSK.app"
    libexec.install "A5 OSK.app", "homebrew.sh", "signing.sh"
    (bin/"a5-osk").write <<~SH
      #!/bin/sh
      exec /bin/bash "#{opt_libexec}/homebrew.sh" "$@"
    SH
  end

  def caveats
    <<~EOS
      Prebuilt for Apple silicon and Intel. Self-signed and not notarized by Apple.
      macOS may block launch. Run a5-osk to start and a5-osk --path to locate the app.
      Grant Accessibility in System Settings > Privacy & Security.
      If you used --enable-signing before upgrading, continue launching via a5-osk
      to keep your existing local identity. New users need no local signing key.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/a5-osk --version").strip
    app = shell_output("#{bin}/a5-osk --path").strip
    assert_path_exists Pathname(app)/"Contents/MacOS/A5 OSK"
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
