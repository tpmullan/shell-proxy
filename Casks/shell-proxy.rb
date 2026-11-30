cask "shell-proxy" do
  version "0.14.3"
  sha256 "34cb4396cd44e8b03d6ae66f4c635e33e631623f8450bc34b72dd9896f53876c"

  url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.3/Shell-Proxy-0.14.3-macos-arm64.tar.gz"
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
