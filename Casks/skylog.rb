cask "skylog" do
  version "0.1.0"
  sha256 "e5791b892c35e3d784c000854f885d54797dde603f15e99c0f871439d0c11866"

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
