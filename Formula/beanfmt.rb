class Beanfmt < Formula
  desc "Fast beancount file formatter with CJK support"
  homepage "https://github.com/Xm798/beanfmt"
  url "https://github.com/Xm798/beanfmt/archive/refs/tags/v0.12.0.tar.gz"
  sha256 "047d856b03bbe5ce78dbce31353b1be83e9b188654949f352ab8caadd15da28f"
  license "MIT"
  head "https://github.com/Xm798/beanfmt.git", branch: "master"

  # The repo also tags VS Code extension releases as vscode/vX.Y.Z.
  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/Xm798/homebrew-tap/releases/download/beanfmt-0.12.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "988463ef9f4dfd6b6c81d48067ab8fece5019c726fac1b9dc980dfbc42d7b3dc"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "351274150f7865425c76b8789763fd4d34298935d10bf81a9eed1f32cd9278dd"
    sha256 cellar: :any,                 x86_64_linux:  "a1a0bca02e297398ef1cb2a1101c84bc1f534edbfeea8fe76ed4627ea94ea8ac"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beanfmt --version")

    (testpath/"main.beancount").write <<~BEANCOUNT
      2024-01-01 open Assets:Cash CNY
      2024-01-02 * "Coffee"
        Expenses:Food  25.00 CNY
        Assets:Cash
    BEANCOUNT
    output = shell_output("#{bin}/beanfmt main.beancount")
    assert_match "Expenses:Food", output
    assert_match "25.00 CNY", output
  end
end
