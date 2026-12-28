# Source of truth for Formula/xref.rb in the alex09x/homebrew-apps tap.
# XRef — Ultra blazing fast binary analysis
# Copyright (c) 2026 Alexander Panasenko
# Contact: alex@prod.codes
# Author: https://prod.codes/about/
# Project: https://github.com/alex09x/xref
# SPDX-License-Identifier: MIT OR Apache-2.0
#
# Rendered and pushed to the tap by .github/workflows/update-homebrew.yml from the published
# prebuilt macOS and Linux release archives. Never builds
# from source, declares no Rust dependency, and never invokes cargo.
class Xref < Formula
  desc "Ultra blazing fast ELF, Mach-O, PE and .NET analysis, pseudo-C, live inspection"
  homepage "https://xrefcode.com"
  version "0.14.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.12/xref-v0.14.12-aarch64-apple-darwin.tar.gz"
      sha256 "1dd0ea47d3c648db8d6e993f50f6e77e95eec6e8f6446c66b4220e61a38bd5d2"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.12/xref-v0.14.12-x86_64-apple-darwin.tar.gz"
      sha256 "252d6eeb1c834de41e89e30cb1d36de3e23339d018f5abc942f8f8abb5da46cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.12/xref-v0.14.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7366d4325a015b0cb8bc896299560fd398d410bb6bc9247b388eff39b9fa2cd"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.12/xref-v0.14.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10f7e3cc815f88d363d6d3674a95b9f92ad53854662ecb3b46c22bb8d3f01547"
    end
  end

  def install
    bin.install "xref"
    doc.install "README.md", "CITATION.cff"
    prefix.install "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    assert_match "xref #{version}", shell_output("#{bin}/xref --version")
  end
end
