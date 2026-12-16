cask "auranotch" do
  version "1.2.0"
  sha256 "d85ecfc2cb41e1cf100acf0b37e373f89bf5cb1d78717f6e5a4621dc1008306e"

  url "https://github.com/wushaonan/AuraNotch/releases/download/v#{version}/AuraNotch-v#{version}.dmg"
  name "AuraNotch"
  desc "Zero-dependency native Swift 6 macOS Notch Dynamic Island & Flow Workstation"
  homepage "https://github.com/wushaonan/AuraNotch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "AuraNotch.app"

  zap trash: [
    "~/Library/Application Support/AuraNotch",
    "~/Library/Caches/com.auranotch.notchisland",
    "~/Library/HTTPStorages/com.auranotch.notchisland",
    "~/Library/Preferences/com.auranotch.notchisland.plist",
  ]

  caveats <<~EOS
    AuraNotch is open-source and currently unsigned with an Apple Developer notarization ticket.
    If macOS Gatekeeper blocks the first launch, either install with:
      brew install --cask --no-quarantine wushaonan/tap/auranotch
    or run:
      xattr -cr /Applications/AuraNotch.app
  EOS
end
