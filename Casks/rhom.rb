cask "rhom" do
  version "0.125.0"
  sha256 "4a2be5093d159898912aab2b1b8a755583b5aba3e1798a66155c243f20b81519"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/0b09321437ad9451002910b17adcc6fc234ae303/4a2be5093d159898912aab2b1b8a755583b5aba3e1798a66155c243f20b81519/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
