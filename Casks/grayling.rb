# Homebrew cask for Grayling: the template of the release. tools/release/fill-templates.mjs fills the version and the checksums; the
# publish workflow puts the result in the tap (github.com/algoprog/homebrew-grayling, Casks/grayling.rb).
#
#   brew install --cask algoprog/grayling/grayling
cask "grayling" do
  arch arm: "arm64", intel: "x64"

  version "0.1.12"
  sha256 arm:   "f86767f848d4795baacc6b0ed096c6af933f0b3c7ccd788305b290cafd03f16d",
         intel: "8566805aa75a27a222ba6ff63e645c32ead06b5ac00d6bf5966f7f83d6d3af8a"

  url "https://github.com/algoprog/grayling/releases/download/v#{version}/Grayling-macos-#{arch}.dmg"
  name "Grayling"
  desc "Small grey words that swim ahead of your cursor: suggestions as you type, in any program"
  homepage "https://github.com/algoprog/grayling"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself.
  auto_updates true
  depends_on macos: ">= :monterey"

  app "Grayling.app"
  # The command line: the engine host that comes inside the app.
  binary "#{appdir}/Grayling.app/Contents/MacOS/grayling"

  uninstall quit: "com.algoprog.grayling"

  zap trash: [
    "~/Library/Application Support/Grayling",
    "~/Library/Caches/Grayling",
    "~/Library/Caches/com.algoprog.grayling",
    "~/Library/WebKit/com.algoprog.grayling",
    "~/Library/LaunchAgents/Grayling.plist",
  ]
end
