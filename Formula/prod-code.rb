class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.6/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "70db0b99348518210bd5dac9ce271a3d243afa88bbbd3e92582818757228c518"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.6/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "557eba82eb8c1697ca61aaa87cae4c499f624db98046241d56edc9a0f7fc1ca0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.6/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "e193e6c6c6f0e5cb298b1cc1309daff1f25427d19c7b0b58f171575aea9b7c45"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.6/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "306d1962797d56527f70235be1c91f86e88128da4c3d26dca647b4943d754bca"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.6/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "cc2b64de8674466ba205b49bebb7dfc82da0b69e2bc84e381cddf3b6a5562b86"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.6/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "4a11207b744db7a430d786b614c545ed07d50dc07b54c1fa78341d002ad319ce"
      end
    end
  end

  def install
    bin.install Dir["prod-code-*"].fetch(0) => "prod-code"
    resource("gateway").stage do
      bin.install Dir["prod-code-server-*"].fetch(0) => "prod-code-server"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prod-code --version")
    assert_match version.to_s, shell_output("#{bin}/prod-code-server --version")
  end
end
