class WallosCli < Formula
  desc "CLI for the Wallos subscription tracker v2 API"
  homepage "https://github.com/Xm798/wallos-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Xm798/wallos-cli/releases/download/v0.1.1/wallos_0.1.1_darwin_arm64.tar.gz"
      sha256 "8e6b84fd0c2537589e7282b2ce47766a3e173861b3d5830b8af3e11d3d8510c3"
    end

    on_intel do
      url "https://github.com/Xm798/wallos-cli/releases/download/v0.1.1/wallos_0.1.1_darwin_amd64.tar.gz"
      sha256 "46cccd01d0b8ee88c7f7c4f468bb7d1f783a673ceb06054598a145c43c39a9eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Xm798/wallos-cli/releases/download/v0.1.1/wallos_0.1.1_linux_arm64.tar.gz"
      sha256 "9568a5ddef41fc02d8bd4cd9ffbdda3bba48573806a8076b524a351f5b901c8b"
    end

    on_intel do
      url "https://github.com/Xm798/wallos-cli/releases/download/v0.1.1/wallos_0.1.1_linux_amd64.tar.gz"
      sha256 "2a0f11eb0487c4b1676ee58670427c084fa9739f908b889951019be4ef988cb7"
    end
  end

  def install
    bin.install "wallos"
    generate_completions_from_executable(bin/"wallos", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wallos version")

    output = shell_output(
      "#{bin}/wallos --url https://wallos.example.com --api-key test-key --dry-run --json sub list",
    )
    assert_match "get_subscriptions.php", output
  end
end
