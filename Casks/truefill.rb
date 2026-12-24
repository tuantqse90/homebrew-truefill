cask "truefill" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "d59eb39bb8e1aba3027aebac6931cb7d7a3c66a4402357d1600a117394cc950f",
         intel: "f29e3f395eb991cac556c410bf70aac609f8805e034a2f71b094aa49ec91e3b0"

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
