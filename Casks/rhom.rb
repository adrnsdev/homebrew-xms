cask "rhom" do
  version "0.118.0"
  sha256 "5acc4d3e575ff994c944e99a1bcccd50d9f0ab5a076ddab00e5c47b2444540b1"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/7fc4b66ded72a0bf50e9d4c53b904ec07aa761a1/5acc4d3e575ff994c944e99a1bcccd50d9f0ab5a076ddab00e5c47b2444540b1/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
