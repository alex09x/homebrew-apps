class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.3/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "361d113d79a484aad42b0c429d074bbed4806d4b466d414653711ab344a9a802"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.3/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "f3fada8b864128f266491565617e0b23581fa4eb20fe7745cd43ab6cf72d3e09"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.3/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "1bd09d39ce31d4a6b55371829eb3babee150eb69a0bc7a52edd864dd39ab35d6"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.3/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "5e7579c3c8b7cee8bea5185401d3a12d6b26441bc7c0215b642e0087ea60ba44"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.3/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "02aab84aee6ed6237e3c9f8468a6019230899c995d7bf07ad6ce1f1559469bfd"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.3/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "d28c43e1b9c6c82f39f458731b0f22c65ce709e3a6a187c9d27bbb949941b9bd"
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
