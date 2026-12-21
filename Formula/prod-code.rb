class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.6.0/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "4f8e1a7c039d003c14869d4b4438a313a8465b3c42fad92a59ad0b83f67f9292"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.6.0/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "5a82fb9b444a8d89920c04552d5d162e3ff262e81b1bc4f95360bf6f6adad6c5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.6.0/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "7212d116c57ba229e4c043f09f76f3a2d9a9475f3a2d369af06ce3d99405c25b"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.6.0/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "c8bf30d46387e387951b4d245743d4e1ba98caa00593cc529823e0cc4c3e8ae4"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.6.0/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "4be757aae22b35ea05350b6eb5b5f5eb7dc9af76d9df10a8f16d66844f513e6e"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.6.0/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "012541e49402bce368d4097c96050c8a0e84fbc286a3c69f16f6ebf57c4dd3d5"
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
