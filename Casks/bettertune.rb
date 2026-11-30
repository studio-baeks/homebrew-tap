cask "bettertune" do
  version "0.1.1"
  sha256 "d4fc7dd435c5e75cec37ec48b62cda10f56b2498fc76974078852c67483c6b6b"

  url "https://github.com/studio-baeks/BetterTune/releases/download/v#{version}/BetterTune.dmg",
      verified: "github.com/studio-baeks/BetterTune/"
  name "BetterTune"
  desc "Per-app volume, output groups with per-device delay, and EQ in the menu bar"
  homepage "https://bettertune.studiobaeks.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "BetterTune.app"

  # BetterTune is signed with a self-signed certificate and is not notarized,
  # so Gatekeeper would otherwise block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/BetterTune.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/BetterTune",
    "~/Library/Caches/com.studiobaeks.BetterTune",
    "~/Library/HTTPStorages/com.studiobaeks.BetterTune",
    "~/Library/Preferences/com.studiobaeks.BetterTune.plist",
    "~/Library/Saved Application State/com.studiobaeks.BetterTune.savedState",
  ]
end
