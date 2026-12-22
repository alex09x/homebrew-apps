class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.7.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.7.2/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "625493df4e96128b249b67d72c8bcdac87dd4872d647d9c89e3e0ee133d94c13"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.2/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "7a1cdf26d52f37f24b1244e9f939933328dd8a824060cc3fce84a33c9519d88a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.2/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "54e94cea71d9f504cc67db2c5ce933d346507964743793a6ea7c0cf73bcfafd1"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.2/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "804256cf9e1898255148dafd1d7fdb0d86563a3fab609c9d02415b6b43d05c60"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.2/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "d0c22c106d671cd32c317c02ce351664db3b8ae4cdbe8cdf49f8fdcca3454ce6"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.2/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "07894a781f5bd18cb451921a3a92f637c546eae844027189cfa1e00700bcc885"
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
