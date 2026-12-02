cask "barklarm" do
  arch arm: "aarch64", intel: "x64"

  version "4.1.2"
  sha256 arm:   "253645d388eb7bf59cd28ef0b1d8238c79cb8949bc844f8072385a0f83dfdb5c",
         intel: "1e800d44f73a987181a43cd8e8005bb0a46d948c6da5a3b34ecc6d92b96e9026"

  url "https://github.com/alvarolorentedev/barklarm-app/releases/download/v#{version}/Barklarm_#{version}_#{arch}.dmg"
  name "Barklarm"
  desc "AI-powered build and monitoring diagnostics"
  homepage "https://www.barklarm.com/"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos

  app "Barklarm.app"

  uninstall quit: "dev.barklarm.app"
end
