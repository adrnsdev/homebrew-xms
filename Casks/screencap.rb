cask "screencap" do
  version "0.20.0"
  sha256 "839bddc75d45b1ca5b91550e72c139235255c3a3cecb5d9dd72806a019bb458b"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/92ca6c5e6fc2d7b08646be13253bf87edd9be6ec/839bddc75d45b1ca5b91550e72c139235255c3a3cecb5d9dd72806a019bb458b/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
