cask "leyline-app" do
  version "1.3.0"
  sha256 "fe1d0f7028a3d84d940564b50d0fb6c9424e2202a27b11c8b5747f4160c74d31"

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
