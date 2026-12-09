cask "rhom" do
  version "0.108.0"
  sha256 "b587954fd01402097b72d58e047e5b337c01d188ce528dee7743e8d44bf8dbbc"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/6c6d923e1693fd41e00f47431da98b9a6bde724e/b587954fd01402097b72d58e047e5b337c01d188ce528dee7743e8d44bf8dbbc/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
