cask "screencap" do
  version "0.17.0"
  sha256 "5c4d341ae6fbd15093e64aa713e5812835322f5d73922809ea56624841e2add3"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/9b0e968b076a374e34fb46777d6573664992e2fe/5c4d341ae6fbd15093e64aa713e5812835322f5d73922809ea56624841e2add3/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
