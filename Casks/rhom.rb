cask "rhom" do
  version "0.127.0"
  sha256 "e6614b1a6f3d136d9084017c0ea80c7c2539a1ddbf291c85df001fa197bc5d8e"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/c95541d2b1f52173f21dc63ca4c77be7ef07ae3d/e6614b1a6f3d136d9084017c0ea80c7c2539a1ddbf291c85df001fa197bc5d8e/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
