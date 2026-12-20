class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.5.0/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "2a3b84510d2fd6a510dfc44e511f4ca726a17464fb2344cf1795847841d6ca64"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.5.0/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "14f1d0c4b0baf9b94544c95962fbe17b8c5cf0f5bde5308c8d2f2a6124dbdeb0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.5.0/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "80c007a557bde8f0eb93525b26d0717f2627d4125446d5f29ce30df21325d665"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.5.0/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "cc860e52cb7ea5e0888bb3cbbbc3aba3b2597bf7cd15c450a11ec162a4b1aa03"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.5.0/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "53b516d7b7f99bc178d6e0b5d5fd16184abce5fbe097704528903aafdbee14bd"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.5.0/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "9653a510e799cf983bc9c0ce1de4f2c14ff66298ba5305c4564a5b758be75450"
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
