class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.1/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "036471c9e2a225d646bafafd53000c213b60ee95755711d67c38d6ed139a3a35"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.1/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "84cf0e1de4431bf5bc8b85accb49136597e34b3897755b757e95a085812f3654"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.1/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "0482eed6b289da894098aa22614812c5fd52cc170b05ced6100056df55ba3b50"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.1/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "dd8003c29c4afa971f9bb5a3283b346db2ba11057f4d3a6d2371b0c90566ac27"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.1/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "df831efb3bca3668699155e1ecdf7f4692eb777a6b0b34c9f25c087aef9a7421"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.1/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "03655aec5aeb585ea9b4cbf6a1ab3bfed23605f95108e9ba12f4d67c5a36c788"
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
