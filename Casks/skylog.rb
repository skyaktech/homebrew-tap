cask "skylog" do
  version "0.2.0"
  sha256 "89ec86690ea94c34c21ab7e0f5f8da381274009284ad4d1bf211954ec481b6be"

  url "https://github.com/skyaktech/skylog/releases/download/v#{version}/Skylog-#{version}.zip"
  name "Skylog"
  desc "Fast viewer for huge log files"
  homepage "https://github.com/skyaktech/skylog"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Skylog.app"
  command_wrapper "skylog", content: <<~EOS
    #!/bin/sh
    exec '#{appdir}/Skylog.app/Contents/MacOS/skylog' "$@"
  EOS

  uninstall quit: "tech.skyak.skylog"

  zap trash: "~/Library/Application Support/skylog"
end
