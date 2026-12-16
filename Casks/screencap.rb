cask "screencap" do
  version "0.15.0"
  sha256 "66ab07df374129ccd054c9ebec6d99972c594f7625425f28ea43d03b559c316a"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/b4f27e5f67a7f37a505888a5c20f60e6b666ad0b/66ab07df374129ccd054c9ebec6d99972c594f7625425f28ea43d03b559c316a/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
