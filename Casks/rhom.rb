cask "rhom" do
  version "0.120.0"
  sha256 "0311f26107b58f6c707b408d21fd653beb496be9ab2fc029a5fb30d76788cec2"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/1fe5fee900cd154b2aed2e0f46891a33fc27bb00/0311f26107b58f6c707b408d21fd653beb496be9ab2fc029a5fb30d76788cec2/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
