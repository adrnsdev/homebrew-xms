cask "rhom" do
  version "0.132.0"
  sha256 "05c776fe9983d54bafa851773859c379a86a2bf4ca09263c351db46a5d83e0cf"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/6ebbe1e85dc07a275e7259c4e3fe96e4a8fa3aa2/05c776fe9983d54bafa851773859c379a86a2bf4ca09263c351db46a5d83e0cf/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
