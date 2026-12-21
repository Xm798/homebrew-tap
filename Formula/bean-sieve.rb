class BeanSieve < Formula
  include Language::Python::Virtualenv

  desc "Rule-based statement importer and reconciler for Beancount"
  homepage "https://xm798.github.io/bean-sieve/"
  url "https://files.pythonhosted.org/packages/c5/70/b517472c853bab9888f5b5d4133392479f61830d08becff276b0385c9b80/beancount_sieve-0.10.0.tar.gz"
  sha256 "60410e1cbd9a05db6d614e91d8ebc775ce9423d67ce3920165e7e1c7ed99dd6c"
  license "MIT"
  head "https://github.com/Xm798/bean-sieve.git", branch: "master"

  bottle do
    root_url "https://github.com/Xm798/homebrew-tap/releases/download/bean-sieve-0.9.0"
    sha256 cellar: :any, arm64_tahoe:   "e7aeeb23baa87c643b52dedcc6dc03c99aa0bc7b7d0ea0bb3234967d20a43c81"
    sha256 cellar: :any, arm64_sequoia: "6bbfa596772805914afda269d3dbf6d508b264fa6c8330faf25069ceb61c8168"
    sha256 cellar: :any, x86_64_linux:  "7d6b047c9e45dfef25e127884c7659306b737d3a89cf96691e4a2237eafa19e1"
  end

  depends_on "bison" => :build
  depends_on "maturin" => :build
  depends_on "meson" => :build
  depends_on "ninja" => :build
  depends_on "rust" => :build
  depends_on "fzf"
  depends_on "libmagic"
  depends_on "pydantic"
  depends_on "pymupdf"
  depends_on "python@3.15"

  uses_from_macos "flex" => :build
  uses_from_macos "libxml2"
  uses_from_macos "libxslt"

  on_linux do
    depends_on "patchelf" => :build
  end

  pypi_packages exclude_packages: %w[pydantic pymupdf]

  resource "beancount" do
    url "https://files.pythonhosted.org/packages/eb/21/ed48e671a5e474c620762a7ea9c6b7f402f847d74dd2b73ceb5d2dec79a3/beancount-3.2.3.tar.gz"
    sha256 "f52c4d237bcb092cbf02a29373d3e59d95349c2828a91491818ae437ee220f74"
  end

  resource "beancount-periodic" do
    url "https://files.pythonhosted.org/packages/20/d8/a11f3fe0b2b5372f411a6a7bfc835dfe07ebe00b8ef6a7458702fd2c0198/beancount_periodic-0.2.1.tar.gz"
    sha256 "51845132294293f9955476abebcd5a936cda039e8e3852b6234bba5d8be9d56f"
  end

  resource "beanfmt" do
    url "https://files.pythonhosted.org/packages/2e/ff/defd39cc2b1f5256e3bda326d74510dc979c89143205dd31a2f682b9eae9/beanfmt-0.12.0.tar.gz"
    sha256 "acc40d250131895598db34daa5689665b70c4cdbe87b0043e293a0bd3e9648ff"
  end

  resource "beangulp" do
    url "https://files.pythonhosted.org/packages/39/e6/5b3307d3035439f60da4372395edec8261852a083278fdbf3a96df0e6395/beangulp-0.2.0.tar.gz"
    sha256 "5c908c45c62c07c4efadd0b03d3cdd145ad3b5e2bab5f5f277e0093a5891241a"
  end

  resource "beautifulsoup4" do
    url "https://files.pythonhosted.org/packages/43/65/318323f98dbee45d42dff61d8f047181bc6f2268a9068cfad035a46be5af/beautifulsoup4-4.15.0.tar.gz"
    sha256 "288e3ca7d54b06f2ac191970bc275c1939cb46d450b255bf6718b04aa37ab4f7"
  end

  resource "chardet" do
    url "https://files.pythonhosted.org/packages/47/92/3d893ac5d338b9a9af34c5b517d77492dcea8a10254254eead4215a96f3f/chardet-7.7.0.tar.gz"
    sha256 "0ba38a05201b0abf7570c12d8af45c30b2af835bd5cc52bfc7105082eda82c1e"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  resource "et-xmlfile" do
    url "https://files.pythonhosted.org/packages/d3/38/af70d7ab1ae9d4da450eeec1fa3918940a5fafb9055e934af8d6eb0c2313/et_xmlfile-2.0.0.tar.gz"
    sha256 "dab3f4764309081ce75662649be815c4c9081e88f0837825f90fd28317d4da54"
  end

  resource "iterfzf" do
    url "https://files.pythonhosted.org/packages/4c/5a/d955b2ee27ffc7bf48fcb99201e071a39bc68aaa3c3daf4fd4e487b7d21d/iterfzf-1.9.0.67.0.tar.gz"
    sha256 "9e9ddeba324a6bf7786f6033d1ed5030c2b36bce86ef63f9e76ecb84529e45ac"
  end

  resource "lxml" do
    url "https://files.pythonhosted.org/packages/7c/b6/bf9f4746ced527642368ca56a9afe7f8c640fbf672c0f3d64d90f3d4a11f/lxml-6.2.1.tar.gz"
    sha256 "6cb01e7459e7a99d0e446ef323ec4e2c50549407d606756d1ed5f3e0dc82b8c6"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/d6/42/7307c420a8571c10f5a10ecc9f5cccbb433093f4ba69e03f32efb09e05e6/markdown_it_py-4.4.0.tar.gz"
    sha256 "fd3818d620986c906b06e15cd8d2013a55fe58c948ce1fe6f2ebf926145a0503"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "openpyxl" do
    url "https://files.pythonhosted.org/packages/3d/f9/88d94a75de065ea32619465d2f77b29a0469500e99012523b91cc4141cd1/openpyxl-3.1.5.tar.gz"
    sha256 "cf0e3cf56142039133628b5acffe8ef0c12bc902d2aadd3e0fe5878dc08d1050"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end

  resource "python-dateutil" do
    url "https://files.pythonhosted.org/packages/66/c0/0c8b6ad9f17a802ee498c46e004a0eb49bc148f2fd230864601a86dcf6db/python-dateutil-2.9.0.post0.tar.gz"
    sha256 "37dd54208da7e1cd875388217d5e00ebd4179249f90fb72437e91a35459a0ad3"
  end

  resource "python-magic" do
    url "https://files.pythonhosted.org/packages/da/db/0b3e28ac047452d079d375ec6798bf76a036a08182dbb39ed38116a49130/python-magic-0.4.27.tar.gz"
    sha256 "c1ba14b08e4a5f5c31a302b7721239695b2f0f058d125bd5ce1ee36b9d9d3c3b"
  end

  resource "regex" do
    url "https://files.pythonhosted.org/packages/d9/ba/c90ca0c8ab62bd547a9d200c2402c19147c2247f5deb4e21701474398be0/regex-2026.12.19.tar.gz"
    sha256 "a37cc60c211acc3964e62acea22188636f90c6d4a017e0b1adf171219f7ae724"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  resource "ruamel-yaml" do
    url "https://files.pythonhosted.org/packages/c7/3b/ebda527b56beb90cb7652cb1c7e4f91f48649fbcd8d2eb2fb6e77cd3329b/ruamel_yaml-0.19.1.tar.gz"
    sha256 "53eb66cd27849eff968ebf8f0bf61f46cdac2da1d1f3576dd4ccee9b25c31993"
  end

  resource "six" do
    url "https://files.pythonhosted.org/packages/94/e7/b2c673351809dca68a0e064b6af791aa332cf192da575fd474ed7d6f16a2/six-1.17.0.tar.gz"
    sha256 "ff70335d468e7eb6ec65b95b99d3a2836546063f63acc5171de367e834932a81"
  end

  resource "soupsieve" do
    url "https://files.pythonhosted.org/packages/57/81/cca525e61310a48ce0e1e52e91e6decd9dbdf3c2c349ff650a97fb401378/soupsieve-4.1.6.tar.gz"
    sha256 "7bf8e1f92ffd3fffa5ed6e6bea5522ffebb7ea54e1d50e53552f3f5973bd6290"
  end

  resource "xlrd" do
    url "https://files.pythonhosted.org/packages/07/5a/377161c2d3538d1990d7af382c79f3b2372e880b65de21b01b1a2b78691e/xlrd-2.0.2.tar.gz"
    sha256 "08b5e25de58f21ce71dc7db3b3b8106c1fa776f3024c54e45b45b374e89234c9"
  end

  allow_network_access! :build

  def install
    venv = virtualenv_create(libexec, "python3.15")
    resources.each do |r|
      case r.name
      when "beancount"
        r.stage do
          # The PyPI flex/bison wrappers duplicate the bison and flex build dependencies.
          inreplace "pyproject.toml", /^\s*'(flex|bison)-bin.*\n/, ""
          venv.pip_install Pathname.pwd
        end
      when "beanfmt"
        # bean-sieve imports the PyO3 module, which the beanfmt formula does not ship.
        venv.pip_install r, build_isolation: false
      when "iterfzf"
        r.stage do
          # The build backend downloads an fzf release unless iterfzf/fzf already exists.
          cp formula_opt_bin("fzf")/"fzf", "iterfzf/fzf"
          venv.pip_install Pathname.pwd
        end
      else
        venv.pip_install r
      end
    end
    venv.pip_install_and_link buildpath

    # Point iterfzf's bundled executable at the fzf formula so it follows fzf upgrades.
    ln_sf formula_opt_bin("fzf")/"fzf", venv.site_packages/"iterfzf/fzf"

    generate_completions_from_executable(bin/"bean-sieve", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bean-sieve --version")
    # The PDF providers import PyMuPDF as fitz.
    system libexec/"bin/python", "-c", "import fitz"

    (testpath/"wechat.csv").write <<~CSV
      微信支付账单明细,,,,,,,,,,
      起始时间：[2030-05-01 00:00:00] 终止时间：[2030-05-31 23:59:59],,,,,,,,,,
      ----------------------微信支付账单明细列表--------------------,,,,,,,,,,
      交易时间,交易类型,交易对方,商品,收/支,金额(元),支付方式,当前状态,交易单号,商户单号,备注
      2030-05-02 08:00:00,商户消费,payee-a,item-a,支出,¥10.00,零钱,支付成功,4200000001,M1001,/
    CSV
    (testpath/"bean-sieve.yaml").write <<~YAML
      providers:
        wechat:
          accounts:
            "零钱": Assets:WeChat
      rules:
        - description: "item-a"
          contra_account: Expenses:Food
    YAML
    (testpath/"ledger.bean").write <<~BEANCOUNT
      2030-01-01 open Assets:WeChat CNY
      2030-01-01 open Expenses:Food CNY
    BEANCOUNT

    system bin/"bean-sieve", "reconcile", "wechat.csv", "-l", "ledger.bean", "-o", "pending.bean"
    assert_match "Expenses:Food  10.00 CNY", (testpath/"pending.bean").read
  end
end
