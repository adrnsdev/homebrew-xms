cask "rhom" do
  version "0.105.0"
  sha256 "b1bd8bf82f834a0e4e7a6923f841e804eafe6ed244bdfb8791a0e9b87621d2c7"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/f2b3db0865c95bac70c497d3e722c24978a1005d/b1bd8bf82f834a0e4e7a6923f841e804eafe6ed244bdfb8791a0e9b87621d2c7/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
