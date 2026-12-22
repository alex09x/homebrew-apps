class ProdCode < Formula
  desc "Run code navigation and builds on registered workers"
  homepage "https://prod.codes/prod-code/"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/prod-code/releases/download/v0.6.1/prod-code-aarch64-apple-darwin", using: :nounzip
    sha256 "2284ebdc0a0673a78734349ec5e7fa927306f90fb54c5db46332ce8043b3561e"
    resource "gateway" do
      url "https://github.com/alex09x/prod-code/releases/download/v0.6.1/prod-code-server-aarch64-apple-darwin", using: :nounzip
      sha256 "c481f5a2a0b390afe8a8d94be9767e4c8a505c16c9d74834bfc9b57943dbf312"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/prod-code/releases/download/v0.6.1/prod-code-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "788b2682bcb5586a5f391fdc84b768c4c1d400bce85b2aee367966fd9dee74f6"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.6.1/prod-code-server-x86_64-unknown-linux-gnu", using: :nounzip
        sha256 "0828dfdb02d51356ff2d533b4b178ad29d1fd4cff6c4a61298d12e5efd1ce072"
      end
    end
    on_arm do
      url "https://github.com/alex09x/prod-code/releases/download/v0.6.1/prod-code-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "798e9f83dcc42e10e74059a1a6e464aea23f27267ead4eecfbba78526d019102"
      resource "gateway" do
        url "https://github.com/alex09x/prod-code/releases/download/v0.6.1/prod-code-server-aarch64-unknown-linux-gnu", using: :nounzip
        sha256 "324f71c4008a0758107860359ce520c9821ad3eab24f0014432e6965d8442fec"
      end
    end
  end

  def install
    bin.install Dir["prod-code-*"].fetch(0) => "prod-code"
    resource("gateway").stage do
      bin.install Dir["prod-code-server-*"].fetch(0) => "prod-code-server"
    end
  end

  def post_install
    return if ENV["PROD_CODE_INSTALL_SKILLS"] == "0"
    return unless quiet_system bin/"prod-code", "skill", "--help"

    opoo "Check prod-code skill status" unless system_command(bin/"prod-code", args: ["skill", "install"]).success?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prod-code --version")
    assert_match version.to_s, shell_output("#{bin}/prod-code-server --version")
  end
end
