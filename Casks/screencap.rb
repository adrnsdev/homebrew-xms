cask "screencap" do
  version "0.16.0"
  sha256 "82b1143cfbabe165e6f320c92a10810dfbf477dda3286e612ca9db117112cdfc"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/d628ed0cccfd624ce2071260d2147f250d151272/82b1143cfbabe165e6f320c92a10810dfbf477dda3286e612ca9db117112cdfc/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"
end
