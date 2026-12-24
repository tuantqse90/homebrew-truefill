cask "truefill" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "13fbbaf0be0d828855d6442c25ef861025e82a809592a933be5ba914eaaea376",
         intel: "ddb550a1af4c4cf8425f540f3a04881af1781cad3c99ff1f313f8a8bfa1041cd"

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
