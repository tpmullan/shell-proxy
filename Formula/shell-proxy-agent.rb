# frozen_string_literal: true

class ShellProxyAgent < Formula
  desc "Shell Proxy agent: reverse SSH tunnels and the jump ProxyCommand"
  homepage "https://github.com/tpmullan/shell-proxy"
  version "0.14.7"

  on_macos do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.7/shell-proxy-agent-macos-arm64"
      sha256 "651d05a2fd82fd6d4e993fbd3de9a167f2502e0bce2986dce9996fb07f6ddfa7"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.7/shell-proxy-agent-macos-amd64"
      sha256 "9b02654a4cd75d681706cf55417d6adb9010c6808021440a2950ebfae37f8cb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.7/shell-proxy-agent-linux-arm64"
      sha256 "e3c9b14550af13b57dcf79cbd6409897381f98da090a6170386d518334ceb4ab"
    end
    on_intel do
      url "https://github.com/tpmullan/shell-proxy/releases/download/v0.14.7/shell-proxy-agent-linux-amd64"
      sha256 "febc909365b6a89114af144b594b3d1aa55eaa269842178dc819666e6ee8b140"
    end
  end

  def install
    bin.install Dir["shell-proxy-agent-*"].first => "shell-proxy-agent"
  end

  test do
    assert_match "shell-proxy-agent", shell_output("#{bin}/shell-proxy-agent --version")
  end
end
