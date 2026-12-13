cask "rhom" do
  version "0.119.0"
  sha256 "f67f1c208705703743057e978471153a867660afb9f0a1777d850549344a9c87"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/d07ca3a165ad800124f35696032536213631a82a/f67f1c208705703743057e978471153a867660afb9f0a1777d850549344a9c87/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
