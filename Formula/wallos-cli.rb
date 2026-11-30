class WallosCli < Formula
  desc "CLI for the Wallos subscription tracker v2 API"
  homepage "https://github.com/Xm798/wallos-cli"
  url "https://github.com/Xm798/wallos-cli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "96d9ac47a77c8bf2f2c67356e9cc82475ca46a11601d98dc1bbab655bfddade1"
  license "MIT"
  head "https://github.com/Xm798/wallos-cli.git", branch: "master"

  bottle do
    root_url "https://github.com/Xm798/homebrew-tap/releases/download/wallos-cli-0.1.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "c37d40474bc9ba0d894001db20d33ae491e5405c572cbf2761104be5c5c203ca"
    sha256 cellar: :any,                 x86_64_linux: "3e34aa7f9187090191d3fb2d0bba611a8107a55af4d4483e56471a41ed740746"
  end

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/cyrus/wallos-cli/internal/cli.Version=#{version}
      -X github.com/cyrus/wallos-cli/internal/cli.Date=#{time.iso8601}
    ]
    system "go", "build", *std_go_args(ldflags:, output: bin/"wallos"), "./cmd/wallos"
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
