cask "rhom" do
  version "0.109.0"
  sha256 "a2d0b959d65c38104921aaaedea09dacd7922e8b22ff43f93ac9aeb3c0758965"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/6a74282e14fa3bcbcfa02270f4d3dea2a76000ec/a2d0b959d65c38104921aaaedea09dacd7922e8b22ff43f93ac9aeb3c0758965/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
