cask "rhom" do
  version "0.130.0"
  sha256 "e559f491b1bae791b6bb5a2e29b4aa9431e1bcc81348343c0a349a8dfa0d4bbf"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/d4a8c74e1d76128ab4d9ac0eac006e238004a04e/e559f491b1bae791b6bb5a2e29b4aa9431e1bcc81348343c0a349a8dfa0d4bbf/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
