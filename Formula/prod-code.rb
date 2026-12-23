class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.7.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.7.5/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "c667802897dcba46c6ad8e10cb74b8d8b39db40f460fd1e8c5f056344823b7b3"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.5/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "78f8445ec6c3d89479369674d06df7ae49268fea2ee13630c7f8f785e4035658"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.5/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "ae6dc4811bdbc052667c6e974e135ad7927ff2f57d0ad9d5680c24e613852415"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.5/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "8f205744af8459dc893352bbb3852c3f29880daf9cf94602e123c34021ac56c6"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.7.5/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "e3109659f5ed9ec7adc36c9962ae15269e932f70590803e54f4cca78afcb816d"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.7.5/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "853a68441d86e31e89ccf1bdbfbbddf7dc697045d5f06463efdca7081eb25f17"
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
