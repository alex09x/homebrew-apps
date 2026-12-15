class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.4.0/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "d78bb098b6ab7aa45c954c951b621c90b795d1b1a3c36f9efd98269e10906174"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.0/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "d1d4c5d005beb6c7fbd746ec7082357d60d64f577d6598cc62f6e2222c4455b6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.0/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "590b612fd04ad35e65b9cc54d0261b61a0402968d183d8e0ace79e8d96b47828"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.0/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "1f91778ba50b1bc5d51544ecee6c324ef6a81ed389d39b669abdde080f28cb69"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.4.0/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "b6f587313df470c208218c1191bc07f6279686c8519b72f6b3ae10681d315959"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.4.0/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "bd47e938da133228429ece464b1ccaf853e955ff36074910c71d18dfbedfd8db"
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
