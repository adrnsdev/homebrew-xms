cask "screencap" do
  version "0.8.0"
  sha256 "c3b6d8671cf55aa3b560089bfefed1e3b29c3312eb1a5bd9be31643a77a08bf4"

  # The commands on https://storage.xms.ie/software write the package token to this file.
  package_token = File.read(File.expand_path("~/.config/xms/package-token")).strip
  url "https://cdn.xms.ie/screencap/builds/0c13631b3f964673caf50ac0eb6dd1d0b2a6c80c/c3b6d8671cf55aa3b560089bfefed1e3b29c3312eb1a5bd9be31643a77a08bf4/Screencap-macos-aarch64.tar.gz",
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
