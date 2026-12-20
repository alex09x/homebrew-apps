class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.7/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "9c49343d1b22c8ce1d616132149a036a5fe21e1a65136d79a104a5929af50708"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.7/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "44b618a442257b761b49bee93479c157c6b88b126637dcbca2946d4b0af40d6c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.7/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "0708c7f1f5e4bd4831fe961c34c7800a5ad586cf6936425310fe4b374ed15f27"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.7/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "4dfe11f622eef12f26f0e13c546493d441273d8796c16f94067bbe042138298a"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.7/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "89e553c4c920ce23e533f8a1a10ff5c567c5140fb8ccf62aab11606e82730426"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.7/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "b08ab656a04cde77ae042187eb7fb0d1b5e04106d9dd8a710690940f552d7cc5"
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
