cask "auranotch" do
  version "1.2.1"
  sha256 "44976ee624b402b91e326b3a4aaa7a5253b80e921ebd038109593aee8cf72134"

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
