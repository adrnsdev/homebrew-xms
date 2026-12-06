cask "screencap" do
  version "0.9.0"
  sha256 "312e3e48d0ef6e1f40627a6aaff34e1b099a58679fb95803142c42c1c9e046dd"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/9d046baa2a5ef98c461f8d0d91e996be4468b0d6/312e3e48d0ef6e1f40627a6aaff34e1b099a58679fb95803142c42c1c9e046dd/Screencap-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{package_token}"
  name "Screencap"
  desc "Screenshot and screen recording tool"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Screencap.app"

  # The app is signed with its own certificate but not notarized, so Gatekeeper would block it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Screencap.app"]
  end
end
