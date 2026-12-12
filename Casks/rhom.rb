cask "rhom" do
  version "0.116.0"
  sha256 "c610332cb31ab157943b9c67de76eb8e063eef8b4b1ef5b672cfa7013b70aafe"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/028a40800f402e7ab7ebea5a356299d9efc37474/c610332cb31ab157943b9c67de76eb8e063eef8b4b1ef5b672cfa7013b70aafe/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
