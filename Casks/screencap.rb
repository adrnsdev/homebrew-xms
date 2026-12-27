cask "screencap" do
  version "0.23.0"
  sha256 "11f0df53ec4a64fc8d7a6fa5470a362eb7579af0044873d0ee4878cbe26a743c"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/d3d99614a5503c86371056a39f8c71b7b902da0d/11f0df53ec4a64fc8d7a6fa5470a362eb7579af0044873d0ee4878cbe26a743c/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
