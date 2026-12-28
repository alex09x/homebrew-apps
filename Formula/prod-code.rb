class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.9.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.9.1/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "9788c37cb0da43b5333524c20f09408ac704e12bae58a03f7302ddf93406abbe"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.1/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "600f8fda0ce66602ee253a245d33a81bb5c9aff640422978330cccc168758b16"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.1/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "695394a22d7beaf797f1896fa9f5e69304b5b6dc8279fbfbeb712f2473f5dd5c"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.1/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "a271e09e1b525dcdd846ea973a9f14173316acbd4ea682c34083d197ffbfff19"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.1/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "7bc932577ab3611c32b79f1343ff107ba1ba2b927e1d1e5ce2a3b83af00cfac1"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.1/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "1bf716f15e0b44239c809521d3d134a12a7d762404ffe01f038c1770bd407989"
      end
    end
  end

  def install
    bin.install Dir["prod-code-*"].fetch(0) => "prod-code"
    resource("gateway").stage do
      bin.install Dir["prod-code-server-*"].fetch(0) => "prod-code-server"
    end
  end

  def caveats
    <<~EOS
      To add the prod-code search skill to your coding agents, run:
        prod-code skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prod-code --version")
    assert_match version.to_s, shell_output("#{bin}/prod-code-server --version")
  end
end
