# frozen_string_literal: true

class ShellProxyAgent < Formula
  desc "Shell Proxy agent: reverse SSH tunnels and the jump ProxyCommand"
  homepage "https://github.com/tpmullan/shell-proxy"
  version "0.14.18"

  on_macos do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.18/shell-proxy-agent-macos-arm64"
      sha256 "24e80aeed7d9b54605afff5439e48bfb14bc43a1f9a8cf61b83a6a110e9502af"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.18/shell-proxy-agent-macos-amd64"
      sha256 "6129614344d53f8e56698e0e4494dfac8e860c6459f0644a80ecf93b4efffc81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.18/shell-proxy-agent-linux-arm64"
      sha256 "354379ef866ee5682e6b146d50c9dccb016180c427b77a116ee96f16e3e62ffd"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.18/shell-proxy-agent-linux-amd64"
      sha256 "87258ea2258e0956b2211cb70afdc29afd936b0822d54f0190d7cfb99c34e44e"
    end
  end

  def install
    bin.install Dir["shell-proxy-agent-*"].first => "shell-proxy-agent"
  end

  test do
    assert_match "shell-proxy-agent", shell_output("#{bin}/shell-proxy-agent --version")
  end
end
