cask "leyline-app" do
  version "1.4.0"
  sha256 "48f499c8ac58890d0951bd2a6198a58d421f6cc684892dda59fb0bce80a45040"

  url "https://github.com/scshafe/leyline-wm/releases/download/v#{version}/leyline-#{version}-macos-universal.dmg"
  name "Leyline"
  desc "Native window manager with per-Space controls"
  homepage "https://github.com/scshafe/leyline-wm"

  auto_updates true
  depends_on macos: :sonoma
  depends_on formula: "jq"

  app "Leyline.app"
  binary "#{appdir}/Leyline.app/Contents/Resources/leyline/bin/ley"

  uninstall launchctl: "org.leyline.leylined",
            delete:    "~/Library/LaunchAgents/org.leyline.leylined.plist"

  caveats <<~EOS
    Open Leyline from Applications to start the per-user service.
    Enable Accessibility and Input Monitoring when prompted.
  EOS
end
