cask "barklarm" do
  arch arm: "aarch64", intel: "x64"

  version "4.0.3"
  sha256 arm:   "055df2eb0dccbb20e2a2ac0985197c1930c3bc75cd42507679b88df222d5a8af",
         intel: "797cd1a26223cd8eb78558dd33c1e3f9b2735591b8daeefe1a7fac8d31d306f0"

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
