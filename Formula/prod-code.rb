class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.4/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "71f7284195c8b72adb104eed4361f90c219b386e9efc93994d0fa80b2d0deab7"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.4/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "223f10b89abbca5c959a3c441cee5d776d824e1cf6036c106fad27179ec3e979"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.4/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "afd9cf3a1d7882b540134c279ea116d6523e89d4ea67d6a9ea1771813dd21cd1"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.4/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "d4a44d3b121338d3c588d91cdfc74708a2b8aca035ae65226ec66bb43a15fd9d"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.4/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "cbd45ed4577f751f03ddeee90c5b9615ef32f7dea82568ee5e9107308a0b032b"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.4/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "266c2cc22fcbe91df80d0f5e9a61726c17a0740a11ccf5cb91b649147aef17e0"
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
