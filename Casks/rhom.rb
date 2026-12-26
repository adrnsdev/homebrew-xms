cask "rhom" do
  version "0.133.0"
  sha256 "cb60887cfaf1e6a35252d710ccb2e460efca355150758b1a5ac36f3a9a721961"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/d90cd3c36a5d2cf7a970e9588933c093db2fc271/cb60887cfaf1e6a35252d710ccb2e460efca355150758b1a5ac36f3a9a721961/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
