# frozen_string_literal: true

# Written by scripts/homebrew.ts in zeabur-oss/zeabur for each release; do not edit.
class Zeaburctl < Formula
  desc "Open Zeabur for any cluster in your kubeconfig"
  homepage "https://oss.zeabur.com/docs/zeabur/"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.4/zeaburctl-v0.3.4-darwin-arm64.tar.gz"
      sha256 "ad753d95287e1b7c215c10e263f05518e62454df6beef22f0b44a8a4ca0d9891"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.4/zeaburctl-v0.3.4-linux-amd64.tar.gz"
      sha256 "42860100c7aae69a3a219fb269fa05accb93275cc2a076520cf9524135b0722e"
    end

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.4/zeaburctl-v0.3.4-linux-arm64.tar.gz"
      sha256 "2416a0668bb5de6aaf98adf7d7a08dcd486935b6d0e29adf3c076f16026571d4"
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
