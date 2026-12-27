cask "rhom" do
  version "0.134.0"
  sha256 "5d2d6a6d568021395688370708030b85eb920c9a36a64907114c70eca3fbff37"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/2909723a22006244a59f5c19209581abe1693773/5d2d6a6d568021395688370708030b85eb920c9a36a64907114c70eca3fbff37/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
