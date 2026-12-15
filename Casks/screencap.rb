cask "screencap" do
  version "0.14.0"
  sha256 "99170ed5c4085b174a4dcb9bd5bf003b16e41d690a542fb6aff15d420a688e3c"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/184aa3dafa01b2bb1ebdfe6b0ef7849d41df425c/99170ed5c4085b174a4dcb9bd5bf003b16e41d690a542fb6aff15d420a688e3c/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
