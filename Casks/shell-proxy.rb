cask "shell-proxy" do
  version "0.14.18"
  sha256 "d0488e5715da4a1279c851ea9abc66d96e9d0d01b69eb5d2d612e0f4889e3fce"

  url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.18/Shell-Proxy-0.14.18-macos-arm64.tar.gz"
  name "Shell Proxy"
  desc "SSH and Mosh terminal app"
  homepage "https://github.com/tpmullan/shell-proxy"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Shell Proxy.app"

  # The app is signed with a developer certificate but not notarized, so strip
  # the download quarantine rather than make every upgrade hit Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Shell Proxy.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.tpmullan.shellproxy",
    "~/Library/Caches/com.tpmullan.shellproxy",
    "~/Library/Preferences/com.tpmullan.shellproxy.plist",
  ]
end
