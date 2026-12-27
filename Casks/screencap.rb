cask "screencap" do
  version "0.22.0"
  sha256 "1bbfd912b63bfab67ee4c1fd8bdea0ff2f5b0f55e7faf0967a74c67344783104"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/6be1bac9da297d786fc3cb9e7052e3dd5d9c3dc6/1bbfd912b63bfab67ee4c1fd8bdea0ff2f5b0f55e7faf0967a74c67344783104/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
