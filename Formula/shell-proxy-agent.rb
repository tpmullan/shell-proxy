# frozen_string_literal: true

class ShellProxyAgent < Formula
  desc "Shell Proxy agent: reverse SSH tunnels and the jump ProxyCommand"
  homepage "https://github.com/tpmullan/shell-proxy"
  version "0.14.20"

  on_macos do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.20/shell-proxy-agent-macos-arm64"
      sha256 "ffd47b9bdeb50cc1d6dccfada14858eed08ccc4f564bddcf26cc0ac25279d118"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.20/shell-proxy-agent-macos-amd64"
      sha256 "59c9f241f29a52d8f682961729cac1ef02d45636d2fe66f1430a23971d770c0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.20/shell-proxy-agent-linux-arm64"
      sha256 "9f5df7eb16a9f33644b667724e2a42f83da58ec0d9bba29968028b09cc532ae0"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.20/shell-proxy-agent-linux-amd64"
      sha256 "32a07d5bfab1460dd74a3b03c0108d62e5a868348b62ee5df45d7513b0c63755"
    end
  end

  def install
    bin.install Dir["shell-proxy-agent-*"].first => "shell-proxy-agent"
  end

  test do
    assert_match "shell-proxy-agent", shell_output("#{bin}/shell-proxy-agent --version")
  end
end
