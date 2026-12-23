class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.7.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.7.4/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "5ed5b5a5babe2ff92ac63d8b2052e674b1e988f7c6042b5c46b6d1256573ac2a"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.4/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "39cdad864786755b9541f418cbe247dcd4d88b31330359f12e8db86d28cca30e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.4/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "3e4f52391a0b77fd482ae24b4469d3bf3058f3215f59925d898da6359f851e73"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.4/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "d464f72bab3d55d130b48650ea92257cb6caa159ca6e2228342c389ca8e39df2"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.4/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "42e652a2fea6316a736785ff1d2b94be8bff3957a695859745971bc2e3c29d12"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.4/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "93053b3d7a1d3714113b10b27340819bc316b2c35bd5181809251e5bd2dd0140"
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
