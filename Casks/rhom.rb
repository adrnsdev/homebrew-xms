cask "rhom" do
  version "0.113.0"
  sha256 "88d14fbdb83a61afda18de814d4490aeb024312ab066db86f573e5eb569e5406"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/de6796927e170748ec1245bc12ac03b87b1b555b/88d14fbdb83a61afda18de814d4490aeb024312ab066db86f573e5eb569e5406/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
