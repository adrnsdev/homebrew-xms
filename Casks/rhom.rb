cask "rhom" do
  version "0.117.0"
  sha256 "810fe880440ebcecd28c33c7449a34b2ad087b28cbd8aefc8025e95edc136ef4"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/2aeadaf983e568e56c72e5a3b015bd151f8028fd/810fe880440ebcecd28c33c7449a34b2ad087b28cbd8aefc8025e95edc136ef4/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
