cask "barklarm" do
  arch arm: "aarch64", intel: "x64"

  version "4.1.0"
  sha256 arm:   "df2237f5f1ead90c367c40466cf1a6685f72cc005a3886f9736ac9873c689454",
         intel: "f4dd91b588674d5de4581441e518d38255474674952dd27f61d4761916a69f05"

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
