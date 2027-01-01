class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.9.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.9.3/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "ef9f23bf9282e17052a6688b6e8e7eebe0bfc70ca3b733d02e53ef7fcfc073fb"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.3/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "4ab9e0bd83a90fae361c2c4fa524ec55f5fdcec75bb1eb29df99acf30a7919e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.3/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "65ae3eb67c26eaabaadbdf42e80c427780ce974864f5445c69897b4ee8ae7942"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.3/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "2e75cba94fcfefef81145adb5928c6bdcd5389898972c14809e82b6f064daaad"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.9.3/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "47c8c9951a8014a5650d7b161efe0139ab9b635a25eac4b0e7711d9c9aacca8a"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.9.3/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "515dfd428b683eda6537f8d18fed9d86a905f4e6220ce08507c491053425ad0c"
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
