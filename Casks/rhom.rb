cask "rhom" do
  version "0.138.0"
  sha256 "be1ff8dd4964b2873961ce1f61e5252edc3202f2c047572676491dcd24b7cf79"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/0926bf0ac0007b0321377e227a6f73631d80a7df/be1ff8dd4964b2873961ce1f61e5252edc3202f2c047572676491dcd24b7cf79/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
