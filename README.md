# Leyline Homebrew tap

Leyline runs on macOS 14 or later. Choose one installation method. Both install
the `ley` command and supply `jq` for CLI diagnostics.

## Signed app

```sh
brew install --cask scshafe/tap/leyline-app
```

Open Leyline in Applications. Use **Permissions and Diagnostics** in its menu
to check Accessibility and Input Monitoring. The Cask uses the same notarized
disk image as [Leyline’s releases](https://github.com/scshafe/leyline-wm/releases/latest).
The app can check for updates using Sparkle.

When migrating from the formula, run `brew unlink leyline` before installing
the Cask. Open the new copy and confirm the switch. Check `command -v ley`
for a previous per-user CLI. Settings and learned minimums are preserved.
The first switch to Developer ID signing may require granting permissions again.

## Build from source

```sh
brew install scshafe/tap/leyline
ley install --start
```

This requires Swift 6 or newer and the Python supplied by Xcode Command Line
Tools. The formula builds locally with ad hoc signing. Use the formula for
manual updates. The installer copies Leyline and Recovery to the user
Applications directory.

See [Leyline](https://github.com/scshafe/leyline-wm) for usage, configuration
and recovery instructions. This tap and Leyline use the MIT License.
