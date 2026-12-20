cask "rhom" do
  version "0.124.0"
  sha256 "c1bd4cd452020ae45e94474b0f41b6a83ccab9bacdfa7261fbf4f8a88853aee8"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/4d4d2b6024cd010eede773cf050d87a893d94f19/c1bd4cd452020ae45e94474b0f41b6a83ccab9bacdfa7261fbf4f8a88853aee8/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
