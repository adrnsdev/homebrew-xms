cask "rhom" do
  version "0.123.0"
  sha256 "a06290c13240dd8f6893ead3e10b6f948ac98f238c722390f53d870c5e256ea6"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/eea7ee10c725ef5e34e5480eef22480f7d487d7b/a06290c13240dd8f6893ead3e10b6f948ac98f238c722390f53d870c5e256ea6/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
