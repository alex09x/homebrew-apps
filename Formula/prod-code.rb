class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.8.0/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "eae9073f85e88a03d7438dc1a31077bf820e6548dd9fcb975185697c4ed69885"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.8.0/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "afdd84f7f18cecf70ce1d723d786cb2beb75c85c22fb4fa143a51d7c90e1e574"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.8.0/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "e33e9af28019fd749fbbc730b32672778da4b90d1dfc34f1069afb8f71ec3f3f"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.8.0/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "09c329d25582655fb4cf26752c8aa3e027696c849426806bbdc518ade0ee66e3"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.8.0/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "f8d0bfd217d0d9511268a11adb005c9757ee640f649e3bbe48b3ec82936dee8b"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.8.0/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "8319ba68bd9b4cdae30aedc2aaefeeece0cb7b21e1ebe33dea0c1f31783a4172"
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
