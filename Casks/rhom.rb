cask "rhom" do
  version "0.136.0"
  sha256 "9795aa1df3986bf3aeb380f8759a0b917866710f4b0a701fbafc9e29abc37551"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/801c336eb615e069ceb863dc133adc8eed26343e/9795aa1df3986bf3aeb380f8759a0b917866710f4b0a701fbafc9e29abc37551/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
