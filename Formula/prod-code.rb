class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.5/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "3723bd62966a3af31bd247b9969784efaf48310caac25ad66f6c7fba9ab859df"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.5/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "5c9bdd64d27114eea47976097bd78b2a85a7dfd1fa9808b5efe109b2a93ab417"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.5/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "ff768f52af72214f6afcf636e355bc570354fcad1fab81dc748c21521d848d55"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.5/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "5650dd27840dfddbbe3cf1e71ce47b9680f40c13d47e1869fc2759d337ce8b52"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.5/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "0562259e3fc9691ec84ca606aa8f70e359ba3fc5ee4709b5d868f46363132642"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.5/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "5bab76dae073978b85b93268e26926d4aacb5e8a1773fbca609334c0534d8a3d"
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
