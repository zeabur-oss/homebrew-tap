# frozen_string_literal: true

# Written by scripts/homebrew.ts in zeabur-oss/zeabur for each release; do not edit.
class Zeaburctl < Formula
  desc "Open Zeabur for any cluster in your kubeconfig"
  homepage "https://oss.zeabur.com/docs/zeabur/"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.5/zeaburctl-v0.3.5-darwin-arm64.tar.gz"
      sha256 "3f39a942cc34b696e6eba170c97847eb8b779209a5f68c7754f7c72bc9b39f56"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.5/zeaburctl-v0.3.5-linux-amd64.tar.gz"
      sha256 "f3a8e78b41b781ebcc413ddcd6194d0e155eb2aa68b402af805d19264573ee27"
    end

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.5/zeaburctl-v0.3.5-linux-arm64.tar.gz"
      sha256 "ffcde5ef835b2739e749e55b7da487a31c78b41181a3f9f194c717248e8255e2"
    end
  end

  conflicts_with "zeabur-oss/tap/zeaburctl-beta", because: "both install `zeaburctl`"

  def install
    bin.install "zeaburctl"
  end

  test do
    assert_equal "zeaburctl #{version}", shell_output("#{bin}/zeaburctl --version").strip
  end
end
