class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.2/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "f7cede0a65b882a1e032927a3b64e8c1fff929c39f64961df053126ec319c0bf"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.2/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "b5916bc44b9378325a27a0651c4213e8c434cda5d4555ba0949c78123b30a5c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.2/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "cd5f7f5fb1b0706c97f15430d9a0bfa773cc60ad516eb276d105ef2cd19b297b"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.2/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "dffb44199d6622ff8cadf77e6415286c1d68e73cd6673f1a077b61e513776a53"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.2/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "843bea4cfdb18a6c1eb7135a79f8a698b20d3a5609e0e54571eb0d8df8103fec"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.2/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "d7adc894b7eecfcd98ca7f951a4e88a567322e985012bacde78221b1032bc792"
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
