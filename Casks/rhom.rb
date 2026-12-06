cask "rhom" do
  version "0.103.0"
  sha256 "ef1eb576b9672587155cf1cc7c3f7e1941bfc618ae10c00600c90c4179cfb0ff"

  token_file = File.expand_path("~/.config/xms/package-token")
  token = File.read(token_file).strip if File.exist?(token_file)
  url "https://cdn.xms.ie/builds/f87e61394e1f4bcab3479713d2f936c704b1d8d4/ef1eb576b9672587155cf1cc7c3f7e1941bfc618ae10c00600c90c4179cfb0ff/Rhom-macos-aarch64.tar.gz",
      header: "Authorization: Bearer #{token}"
  name "Rhom"
  homepage "https://storage.xms.ie/software"

  depends_on arch: :arm64
  depends_on :macos

  app "Rhom.app"

  # Rhom is signed ad hoc, not notarized, so Gatekeeper refuses to open it while quarantined.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Rhom.app"]
  end
end
