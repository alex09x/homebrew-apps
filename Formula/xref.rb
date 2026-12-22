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
  version "0.14.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.3/xref-v0.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "cf1e1dbb70a18e05ffdb2a0195b913ec27856a2caf5591992799c7fe15825fbc"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.3/xref-v0.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "43d2abb837d29d2c31ca271122043620675e6a746bf6114ae379751b6e715d64"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.3/xref-v0.14.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "504decea5f893075dc60f9c54dce8d4aa312e23c6eeed99e0d9de1e5f310fe97"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.3/xref-v0.14.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7426a7152135b1f585890a8e74bc7c42d325ad464bcd7c16c44bdcde15b9aff4"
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
