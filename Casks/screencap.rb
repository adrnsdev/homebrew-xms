cask "screencap" do
  version "0.18.0"
  sha256 "cae45404679810328d61b0d73baa7d338b3d7d5998599e15d0d065354b9f6fa1"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/e8c34d7070837e6584a62dc12d925218c393189c/cae45404679810328d61b0d73baa7d338b3d7d5998599e15d0d065354b9f6fa1/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
