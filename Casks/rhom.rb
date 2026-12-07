cask "rhom" do
  version "0.104.0"
  sha256 "591a4ff62e3945ea22625d11bfc660364e295d3eb8ab39fcdbb973eb95dd2cb4"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/0e842a6f625251dcbec35c3c9e599b4f3ae3d748/591a4ff62e3945ea22625d11bfc660364e295d3eb8ab39fcdbb973eb95dd2cb4/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
