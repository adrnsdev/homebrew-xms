cask "rhom" do
  version "0.114.0"
  sha256 "9acdb5cbf7352419b0f4aedf6cf62842738d306e0c0ca722f212c0c2546d2d25"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/e9eb4421aaff42538e21e8393523f99438e6e288/9acdb5cbf7352419b0f4aedf6cf62842738d306e0c0ca722f212c0c2546d2d25/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
