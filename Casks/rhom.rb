cask "rhom" do
  version "0.121.0"
  sha256 "7c6ee75251e687b5189ead488de508f12e368749a2b2c055a18b15d64da7d838"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/4d6e1b646eb060f0bf177a4dfe49fa5fc31a3ed0/7c6ee75251e687b5189ead488de508f12e368749a2b2c055a18b15d64da7d838/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
