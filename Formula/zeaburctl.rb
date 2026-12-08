# frozen_string_literal: true

# Written by scripts/homebrew.ts in zeabur-oss/zeabur for each release; do not edit.
class Zeaburctl < Formula
  desc "Open Zeabur for any cluster in your kubeconfig"
  homepage "https://oss.zeabur.com/docs/zeabur/"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.8/zeaburctl-v0.3.8-darwin-arm64.tar.gz"
      sha256 "a1651b49633a1543ac3ab1f716560e41d39b374a3ffa0b96245ed9ac07bbf752"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.8/zeaburctl-v0.3.8-linux-amd64.tar.gz"
      sha256 "6e37edbd2a1c367abefbc5b15d9c1a3d0e2a292b1766af32b764709d6a4dd302"
    end

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.8/zeaburctl-v0.3.8-linux-arm64.tar.gz"
      sha256 "41615d1cc106df7351439d06b3c7b836ab5282c120fd119c1d8050add9cb5681"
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
