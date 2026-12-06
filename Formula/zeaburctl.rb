# frozen_string_literal: true

# Written by scripts/homebrew.ts in zeabur-oss/zeabur for each release; do not edit.
class Zeaburctl < Formula
  desc "Open Zeabur for any cluster in your kubeconfig"
  homepage "https://oss.zeabur.com/docs/zeabur/"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.7/zeaburctl-v0.3.7-darwin-arm64.tar.gz"
      sha256 "878295906d94b911db1fdea853f18f6dcc75e38efbf3fe2d8357934d9b9f86c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.7/zeaburctl-v0.3.7-linux-amd64.tar.gz"
      sha256 "a31b113dec0c822142e5c17fba0f5d316ff9f218f92203142a4e667c819a1880"
    end

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.7/zeaburctl-v0.3.7-linux-arm64.tar.gz"
      sha256 "21b74a1e7ed2ac4604b1ae3a7c160513a48696061ca82329996293c6b18747b4"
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
