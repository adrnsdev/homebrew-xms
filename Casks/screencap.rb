cask "screencap" do
  version "0.13.0"
  sha256 "d185a50e1ea0adff9d5ccb2d9959b9e973fd349a694a13d20825f80794767ac1"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/acb8e5ef81ae49eace517575cccd6d8c731f4f7c/d185a50e1ea0adff9d5ccb2d9959b9e973fd349a694a13d20825f80794767ac1/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
