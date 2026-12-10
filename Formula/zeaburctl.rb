# frozen_string_literal: true

# Written by scripts/homebrew.ts in zeabur-oss/zeabur for each release; do not edit.
class Zeaburctl < Formula
  desc "Open Zeabur for any cluster in your kubeconfig"
  homepage "https://oss.zeabur.com/docs/zeabur/"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.9/zeaburctl-v0.3.9-darwin-arm64.tar.gz"
      sha256 "955478cd70ad619b0dca76a345604130d771bb23ae8036639f0e66ec33cde0ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.9/zeaburctl-v0.3.9-linux-amd64.tar.gz"
      sha256 "fd0a0963b90c60b6ef1560d885bd90a2cbca08392382cfcf4f157ec9fef33824"
    end

    on_arm do
      url "https://github.com/zeabur-oss/zeabur/releases/download/v0.3.9/zeaburctl-v0.3.9-linux-arm64.tar.gz"
      sha256 "a7506a3cdbb51527a82243d6b268a0d772a7f6ba134150898475865e5b54a1c1"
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
