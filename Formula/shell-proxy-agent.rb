# frozen_string_literal: true

class ShellProxyAgent < Formula
  desc "Shell Proxy agent: reverse SSH tunnels and the jump ProxyCommand"
  homepage "https://github.com/tpmullan/shell-proxy"
  version "0.14.17"

  on_macos do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.17/shell-proxy-agent-macos-arm64"
      sha256 "f2d0d9bdb122ba294957312083d13653ac84a32cdfbddba17ab7237dd64ec210"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.17/shell-proxy-agent-macos-amd64"
      sha256 "520a70becd58103c6f4da64439cdc403ea795fee06915a534ead4bf56f416874"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.17/shell-proxy-agent-linux-arm64"
      sha256 "1457bf4c8948e11f75949eac50d5bb2adf6297dd3a67c71f1b21fa58193b5951"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.17/shell-proxy-agent-linux-amd64"
      sha256 "1f9d9108a04b64e7257510a58d0bfa4b009cee1be0f8394c27abf55db0d588d5"
    end
  end

  def install
    bin.install Dir["shell-proxy-agent-*"].first => "shell-proxy-agent"
  end

  test do
    assert_match "shell-proxy-agent", shell_output("#{bin}/shell-proxy-agent --version")
  end
end
