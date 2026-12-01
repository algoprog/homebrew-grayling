# Homebrew cask for Grayling: the template of the release. tools/release/fill-templates.mjs fills the version and the checksums; the
# publish workflow puts the result in the tap (github.com/algoprog/homebrew-grayling, Casks/grayling.rb).
#
#   brew install --cask algoprog/grayling/grayling
cask "grayling" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "bc58e67b964fdb652631b85e766aba7c89cf8872e1865c3df59d5d15bedd2f95",
         intel: "ff2206d7a0358c6444c3f7ca925a8095d427780a22c58dff9d2bdc7b04b62c4b"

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
