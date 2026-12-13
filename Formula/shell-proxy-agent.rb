# frozen_string_literal: true

class ShellProxyAgent < Formula
  desc "Shell Proxy agent: reverse SSH tunnels and the jump ProxyCommand"
  homepage "https://github.com/tpmullan/shell-proxy"
  version "0.14.10"

  on_macos do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.10/shell-proxy-agent-macos-arm64"
      sha256 "fd272a49eeee3859fbea37fa96f3147d3da9f4cff19fcc81447e411c0dea4e53"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.10/shell-proxy-agent-macos-amd64"
      sha256 "b3e446235f2665fa663f4fe644b0c5eb541ccf093f818912e290738b304b968c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.10/shell-proxy-agent-linux-arm64"
      sha256 "8824a263f19f941a95e7641140a14b3b04af6b00deb1f107f3247ec72681cd1c"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.10/shell-proxy-agent-linux-amd64"
      sha256 "03a5c33791a5f6fa13fdd67cdfbb1042c56bb55e2a4d5b43dbfd813affa0b118"
    end
  end

  def install
    bin.install Dir["shell-proxy-agent-*"].first => "shell-proxy-agent"
  end

  test do
    assert_match "shell-proxy-agent", shell_output("#{bin}/shell-proxy-agent --version")
  end
end
