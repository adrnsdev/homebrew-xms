cask "rhom" do
  version "0.128.0"
  sha256 "f5dab94033bb127ff24b72facd7c4fe81e4bac50800459314eb2cd44d78a82c5"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/13d66dc0de227ae905e2f63ed388e09c2acf4f9d/f5dab94033bb127ff24b72facd7c4fe81e4bac50800459314eb2cd44d78a82c5/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
