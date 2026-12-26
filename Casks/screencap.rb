cask "screencap" do
  version "0.21.0"
  sha256 "8568aac8a55c566cc7c40d2645dd1514670eb81865f8dc534ad490ffc7949ad7"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/6b9c31db67cd963329474a492f1df3e47c2ae899/8568aac8a55c566cc7c40d2645dd1514670eb81865f8dc534ad490ffc7949ad7/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
