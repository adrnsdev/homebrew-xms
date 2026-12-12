cask "rhom" do
  version "0.112.0"
  sha256 "9f3745ba5e01901da64d31dac947e481b6638f2cd8070194da7427bf75057265"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/7054f5adefc47b3bd8bbbaf112318aa1a721034b/9f3745ba5e01901da64d31dac947e481b6638f2cd8070194da7427bf75057265/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
