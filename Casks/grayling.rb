# Homebrew cask for Grayling: the template of the release. tools/release/fill-templates.mjs fills the version and the checksums; the
# publish workflow puts the result in the tap (github.com/algoprog/homebrew-grayling, Casks/grayling.rb).
#
#   brew install --cask algoprog/grayling/grayling
cask "grayling" do
  arch arm: "arm64", intel: "x64"

  version "0.1.13"
  sha256 arm:   "2293dee7177fe7d8ca14661d3201c31c2fa0df9e1a9be7ed8997153194088a48",
         intel: "1e599b2e12a5e1019f73726b33275faafd26a5c8a08b23a2fb2f02e03fb06855"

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
