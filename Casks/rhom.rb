cask "rhom" do
  version "0.131.0"
  sha256 "f90c42007031cb8b7f3e0957d2e9238d6f676786fb6579103c6988fa5e82b4f8"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/e7f9b1cca6300e30d73e536fa13e09e576986ee7/f90c42007031cb8b7f3e0957d2e9238d6f676786fb6579103c6988fa5e82b4f8/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
