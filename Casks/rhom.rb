cask "rhom" do
  version "0.135.0"
  sha256 "3fe776c90b2500bd8e4f1ee3ea3ccad7a6dbb97e6d329fd42204edba0ffb6f37"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/b9a898d25f4a5ee6a86cde146cf2da334114dd6c/3fe776c90b2500bd8e4f1ee3ea3ccad7a6dbb97e6d329fd42204edba0ffb6f37/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
