class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.9.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.9.2/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "485d80fab036682f91baae261ecad761941731f1b964ca23f4dfec8e194ec5b1"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.2/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "95f02df9c0840a206658101cb6ded16e13a5546578d5c6424fb86bccce382a72"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.2/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "f8166f72dd90c1b2720b4219e5a5fb42f94ad564b827d7c513e90c33f5e748e1"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.2/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "5631097a63f76682158bebe9022c18cf3379459d9c12609ddfdf204f1d0195e4"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.2/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "44898c3c4b47a751b3f6299043f31b28d685716fab904b26b90b04e49ffd8a28"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.2/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "cedfd90ce869aaf09c38f292b8116ff764f234a3f97bab07c6ab5517321ddc1d"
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
