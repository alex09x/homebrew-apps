class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.7.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.7.3/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "36136828239491335823b625125d8a61d62564cbb989d2ceb3954fa4253118f3"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.3/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "155e311d37f49aad9e756c32c59e56430e2611ab91fb0a5c732d3022e9e8c342"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.3/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "c293d67ff4d551581a71dbe9d5ffcc5cff68b35ce2bc82c6ffe28c27887635f8"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.3/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "5781dee6788515187d089ab682b1ca63feb74a8861aa1afb71277f6563927511"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.3/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "0f8985f17aa74b20184276c94ac6444f8c4be9e9d2e0cff50d834746ff384c5f"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.3/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "8793365d59c2cc4e4bef5de540b5baa54e9d3fad180334e81e229860cb646383"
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
