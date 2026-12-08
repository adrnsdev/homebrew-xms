cask "rhom" do
  version "0.107.0"
  sha256 "6b305c088c2fd68c83a04c1491b794fe633135d76662fa7ea51ddbbfb2c327c4"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/f6290ea3468e24251aaaec708c04634c78391899/6b305c088c2fd68c83a04c1491b794fe633135d76662fa7ea51ddbbfb2c327c4/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
