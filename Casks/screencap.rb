cask "screencap" do
  version "0.19.0"
  sha256 "de3bf38d4e6845f9510ce3803a092bc50d9dc497fbe07e8ba5afe3c1c8bf8e86"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/6ada4eff8506a57b438cd4ffb46796a12bfe0c55/de3bf38d4e6845f9510ce3803a092bc50d9dc497fbe07e8ba5afe3c1c8bf8e86/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
