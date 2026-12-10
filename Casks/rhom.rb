cask "rhom" do
  version "0.110.0"
  sha256 "cf303efae50b68f0c24d72e3968706dd4df883fe59b61d8eadee1680b4ada00f"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/29a066b684b4297416a36509f9115ce50fe706a5/cf303efae50b68f0c24d72e3968706dd4df883fe59b61d8eadee1680b4ada00f/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
