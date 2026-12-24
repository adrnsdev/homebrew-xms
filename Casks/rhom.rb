cask "rhom" do
  version "0.129.0"
  sha256 "9580d0e086e5f755d2f8c37b8bc8bb7826da4782a85b52c57d031f09e504a1ce"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/3f9ef3bae6e69c79e25eb26beeaf01697e28ea08/9580d0e086e5f755d2f8c37b8bc8bb7826da4782a85b52c57d031f09e504a1ce/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
