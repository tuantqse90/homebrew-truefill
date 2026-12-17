cask "truefill" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "be53daa05d4626dca60d2ec266f8131cd3ea3610d11ac471d32f06db7139aa24",
         intel: "a423202c4edc99bcc07fee213a38def38e2bd3603cd46b6e94e0f4ea42c4f721"

  url "https://github.com/tuantqse90/truefill/releases/download/v#{version}/Truefill_#{version}_#{arch}.dmg"
  name "Truefill"
  desc "Strategy tester for trading bots written in Python"
  homepage "https://getchord.xyz/truefill"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Truefill.app"

  zap trash: [
    "~/Library/Application Support/xyz.truefill.app",
    "~/Library/Caches/xyz.truefill.app",
    "~/Library/Saved Application State/xyz.truefill.app.savedState",
    "~/Library/WebKit/xyz.truefill.app",
  ]

  caveats <<~EOS
    Truefill is not notarised by Apple yet, so macOS asks once the first time it opens:
      open Truefill, click Done, then System Settings, Privacy & Security, Open Anyway.
    Or, in Terminal:
      xattr -dr com.apple.quarantine /Applications/Truefill.app
  EOS
end
