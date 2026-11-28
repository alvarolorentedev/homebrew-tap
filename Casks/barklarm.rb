cask "barklarm" do
  version "4.0.3"
  sha256 "055df2eb0dccbb20e2a2ac0985197c1930c3bc75cd42507679b88df222d5a8af"

  url "https://github.com/alvarolorentedev/barklarm-app/releases/download/v#{version}/Barklarm_#{version}_aarch64.dmg"
  name "Barklarm"
  desc "Build and observability monitoring application"
  homepage "https://www.barklarm.com/"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Barklarm.app"

  uninstall quit: "dev.barklarm.app"
end
