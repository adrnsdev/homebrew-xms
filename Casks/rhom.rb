cask "rhom" do
  version "0.106.0"
  sha256 "3860f6782f70049e38318a0a76a36c180ded117d95dda37ff15a2278a126ebd6"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/956864ed88380a330115641bd14dd41ca1be097c/3860f6782f70049e38318a0a76a36c180ded117d95dda37ff15a2278a126ebd6/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
