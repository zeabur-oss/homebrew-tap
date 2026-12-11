# frozen_string_literal: true

# Written by scripts/homebrew.ts in zeabur-oss/zeabur for each release; do not edit.
class Zeaburctl < Formula
  desc "Open Zeabur for any cluster in your kubeconfig"
  homepage "https://oss.zeabur.com/docs/zeabur/"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.11/zeaburctl-v0.3.11-darwin-arm64.tar.gz"
      sha256 "d78c290706b4f1b11414d8a912fa8303ebf89e7c8f0e8adb417b7f8ac0a44533"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.11/zeaburctl-v0.3.11-linux-amd64.tar.gz"
      sha256 "bb5bc2498ab5f27a89070282b0db811b5a0198861d1a36241adb3e0afb15c0d4"
    end

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.11/zeaburctl-v0.3.11-linux-arm64.tar.gz"
      sha256 "14f42762792daf22d97401ff033bfbc660c1cf465bbe4be99e1152ddcc996374"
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
