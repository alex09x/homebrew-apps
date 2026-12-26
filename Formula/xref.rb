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
  version "0.14.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.5/xref-v0.14.5-aarch64-apple-darwin.tar.gz"
      sha256 "381f6d3a2d9f63397f51e9488cab90ebf89c71de25e84f9f92972a4277e8a22f"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.5/xref-v0.14.5-x86_64-apple-darwin.tar.gz"
      sha256 "85357e1f721676907e92eed237cebab8375d611e783e491fb86ef1b7d4aae6c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.5/xref-v0.14.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02743c5fb020660e95a87513b7c617abe3c1e0b3aff960299be793fe8ec13e7b"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.5/xref-v0.14.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c8b441ff470087a39c32796e2ddb3ef283a2cd8a6a2d8b05fb1fe2e2c4f3115"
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
