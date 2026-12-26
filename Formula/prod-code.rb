class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.9.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.9.0/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "eb67bdbfda0dcc2fab2c8dad01bd3f3b0e351a8b1a47e402b03ec8b2c7a407ee"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.0/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "3bd9a46cd882f555f6526c37fad84f4c512e43cd582c4474fea0540e5ae2cb82"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.0/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "b27f1e31817b4fc67a36077209917249790e0804f65de06a037064cf3a179596"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.0/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "bae8cb4df8f86fe43e72caef3d04e974fc87e7112f444e671c37a442b0236411"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.0/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "5546c3b4d67147d2a42acbc93b4e3746feaea0219f35677deea71461c3be6220"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.0/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "59eddefeed2a221c06a79900baf49e0801854cf09deb285587333475aaaef9dc"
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
