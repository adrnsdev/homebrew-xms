cask "rhom" do
  version "0.111.0"
  sha256 "ff3675d3e6eabeb8af64640c37d0537db56cd123a7c082c0baa702f0ff74b671"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/ca56be895772b90d144b52cff312540afc960bbc/ff3675d3e6eabeb8af64640c37d0537db56cd123a7c082c0baa702f0ff74b671/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"
end
