cask "barklarm" do
  arch arm: "aarch64", intel: "x64"

  version "4.1.1"
  sha256 arm:   "7c097a2d7f5918deb49024b10e0449040b08509781ee3add03fdb5fe4a6d9a22",
         intel: "627c81e9ef879c924bbd444759a61b2be18f63f11eb4285e7596f5b5195a1bf4"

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
