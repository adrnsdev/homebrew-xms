cask "screencap" do
  version "0.12.0"
  sha256 "3251edf0ff5e2f8e57ff7d2c572d0e8daedd430e6256fdea83357af1903ca722"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/17635b65aef842e73753ff1af73d98dfcca04b49/3251edf0ff5e2f8e57ff7d2c572d0e8daedd430e6256fdea83357af1903ca722/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
