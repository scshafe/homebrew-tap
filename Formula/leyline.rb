class Leyline < Formula
  desc "Native macOS window manager with per-Space controls"
  homepage "https://github.com/scshafe/leyline-wm"
  url "https://github.com/scshafe/leyline-wm/releases/download/v1.2.0/leyline-1.2.0-source.tar.gz"
  sha256 "6e8f8726104444423411831f33c450ccf6ae547e21bab22bf0826b8145debe31"
  version "1.2.0"
  license "MIT"
  depends_on macos: :sonoma
  depends_on "jq"

  def install
    # Homebrew already sandboxes the build; SwiftPM cannot nest sandbox-exec.
    system "bin/leylined-build", "--disable-sandbox"
    system "bin/leyline-recovery-app-build"
    system "/usr/bin/python3", "scripts/release/package_release.py", "--assemble-only", "--output", "assembled"
    libexec.install "assembled/Leyline.app", "assembled/Leyline Recovery.app", "install.sh"
    bin.write_exec_script libexec/"Leyline.app/Contents/Resources/leyline/bin/ley"
  end

  def caveats
    <<~EOS
      Run: ley install --start
      This copies both apps to ~/Applications and registers the per-user service.
      Allow Accessibility and Input Monitoring when requested.
      Local builds are ad-hoc signed; updates may require renewed permissions.
      Source builds require Swift 6 or newer from Xcode Command Line Tools.
    EOS
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/ley --version")
  end
end
