cask "truefill" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "f1c629d85a7c98fd4d28e594e55c6fc8599636a0b1f1db4c2926074d6bdefe02",
         intel: "eefe02bb5f11cbb0c86a2359d99afa3761e8e4fbcc022d0352b49574e077a655"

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
