cask "skyed" do
  version "1.1.0"
  sha256 "4c29378b467a828331966beb1343c76c95fee330c04e50ab9e349f08b6dfdda3"

  url "https://github.com/skyaktech/skyed/releases/download/v#{version}/Skyed-#{version}.zip"
  name "Skyed"
  desc "Small, fast text editor"
  homepage "https://github.com/skyaktech/skyed"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Skyed.app"
  binary "#{appdir}/Skyed.app/Contents/Helpers/skyed"

  uninstall quit: "tech.skyak.skyed"

  zap trash: "~/Library/Preferences/tech.skyak.skyed.plist"
end
