class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.7.0/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "345fa934e5471d3f2ea1f49bbbf68c0126ea152019cda0c75a144a2ff8cb9327"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.0/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "bb02e5d93cb544478c248159daf766a7fb85097985ea2929900b3923c1232f86"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.0/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "dede3d9e4f5bcafb7d1fbc2c0d4cc574eee3b2b8aa0efbec96873f168971b658"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.0/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "5af230400c4c47c928ca5d2fbee19dc3e3c5ed285954c15a3d8a4d3806a1d280"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.0/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "6f5dfbddd791043b1f2deb0bfc6bd74e5d62248731cc34315a67463514f5b710"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.0/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "a413b8a41eda564f993bb7c30ed7427e9219eca945bfa52da2eaaccb5b97d41e"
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
