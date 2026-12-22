cask "rhom" do
  version "0.126.0"
  sha256 "ee7e7b12ca55896b37c0de6a57971aeaaf3e602c6217d81d3d8b45229a20ea37"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/a73dce02a4cb2182feedd2479e4f31de0cdb1825/ee7e7b12ca55896b37c0de6a57971aeaaf3e602c6217d81d3d8b45229a20ea37/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
