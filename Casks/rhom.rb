cask "rhom" do
  version "0.137.0"
  sha256 "ea51100443163d325f8189e0e072745603b274b3938cbfff3d85786d257ea2bf"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/386b8c187b9755ac7c68eff219d7a70faf859617/ea51100443163d325f8189e0e072745603b274b3938cbfff3d85786d257ea2bf/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
