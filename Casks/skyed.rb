cask "skyed" do
  version "1.0.0"
  sha256 "b190a6902e633c3243492770c33208d7f6446c1f79ddb1184b69fb7452439722"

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
