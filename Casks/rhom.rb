cask "rhom" do
  version "0.122.0"
  sha256 "5d1d590a0ae98e7b576430cb5a04e283e38e1ef8a2888ac99709f04c8a34d602"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/88530e2502267e4b55462725d1b4675f66342dd2/5d1d590a0ae98e7b576430cb5a04e283e38e1ef8a2888ac99709f04c8a34d602/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
