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
  version "0.14.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.0/xref-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "d68a5eb620b910d2489532f2b36604e79ade87f27643065267d552adca3459a2"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.0/xref-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec0ba29f67730204941fab6ee234a930ec90f4db7d014e9d76e24d370ce8f661"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.0/xref-v0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb4359a8a1426ceb66b8b5cc3e3eef146638e58a46aa8890d47b636a0615682c"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.0/xref-v0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "491b9b39d6c7725762dd90011dcfe267d98e9e0c634cec3113d5d32ec1da73ed"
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
