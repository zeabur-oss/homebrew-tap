# frozen_string_literal: true

# Written by scripts/homebrew.ts in zeabur-oss/zeabur for each release; do not edit.
class Zeaburctl < Formula
  desc "Open Zeabur for any cluster in your kubeconfig"
  homepage "https://oss.zeabur.com/docs/zeabur/"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.6/zeaburctl-v0.3.6-darwin-arm64.tar.gz"
      sha256 "d7e992ce390de614f5d0397f834c6f98159519661d3fc6e86ae1812ac22f2fb4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.6/zeaburctl-v0.3.6-linux-amd64.tar.gz"
      sha256 "0e91bc50b9abc9e6f56e8b2fd3fe28a35067853b763c58f5d1fc35c44e3cf5d8"
    end

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.6/zeaburctl-v0.3.6-linux-arm64.tar.gz"
      sha256 "5535ced0edba2acb312858dbbe8985c1ca7ac4bee2623d189514c39dcb893bb8"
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
