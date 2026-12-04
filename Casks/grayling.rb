# Homebrew cask for Grayling: the template of the release. tools/release/fill-templates.mjs fills the version and the checksums; the
# publish workflow puts the result in the tap (github.com/algoprog/homebrew-grayling, Casks/grayling.rb).
#
#   brew install --cask algoprog/grayling/grayling
cask "grayling" do
  arch arm: "arm64", intel: "x64"

  version "0.1.10"
  sha256 arm:   "183283917d139466782f0cceb08ecbe378a46b1e95690a7765313a30aa25c4e7",
         intel: "2bf18089c4f428c2dfac76e3050d3dae454d47da9f94a94adc39584b6785df29"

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
