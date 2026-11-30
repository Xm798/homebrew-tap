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
