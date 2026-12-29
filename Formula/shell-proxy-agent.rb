# frozen_string_literal: true

class ShellProxyAgent < Formula
  desc "Shell Proxy agent: reverse SSH tunnels and the jump ProxyCommand"
  homepage "https://github.com/tpmullan/shell-proxy"
  version "0.14.19"

  on_macos do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.19/shell-proxy-agent-macos-arm64"
      sha256 "4cb4555cb994ccfbf516eda3e231e0c5e1546ac42c2f7c2d88b32819dbeb000f"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.19/shell-proxy-agent-macos-amd64"
      sha256 "e7bb528bd74ed47f942d7bfbc7ba47c24be59602513296fc75735a43219faee9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.19/shell-proxy-agent-linux-arm64"
      sha256 "c2f90c057b045eea05eeab56ad06c289a47530dd95e6000db2b1ccae366c613d"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.19/shell-proxy-agent-linux-amd64"
      sha256 "afefb4c9ed8681652f893d0d847b9e4ffe4175bab3442d35e26185043b39fe71"
    end
  end

  def install
    bin.install Dir["shell-proxy-agent-*"].first => "shell-proxy-agent"
  end

  test do
    assert_match "shell-proxy-agent", shell_output("#{bin}/shell-proxy-agent --version")
  end
end
