cask "rhom" do
  version "0.115.0"
  sha256 "548a92474cde3e944b32d1292ea83ce375320f1d0fad0aaa94f73b932e7f8f9d"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/5c0388796b3d1018b72c9392bdb365af18378367/548a92474cde3e944b32d1292ea83ce375320f1d0fad0aaa94f73b932e7f8f9d/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
