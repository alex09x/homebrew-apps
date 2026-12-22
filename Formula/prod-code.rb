class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.7.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.7.1/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "fdf3e0f41196ff95201ad5eed32462af6a72411c4951ee4e032520544008fe77"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.1/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "0784a3fb1a2ddeb94dbe4853b99f452ef5b5e9ef5316df1ebba0573ae2330515"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.1/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "c2066ec351ec1ab08e782f77543c0056863f0879b38a79cf6bcb92df1f92b085"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.1/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "7fa49916b8e0b710236e63a83fcfa0748efba3398977c328b7aaad47938e32c9"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.1/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "6057c227697e9525db3c8a8ab1ce46cc781b83aa66197684022ad7d3d96f9ab2"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.1/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "3d0a9acd6d60eb66820cc0b523bef489a33cbf267cc1ccb400b4e7f89207d0bf"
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
