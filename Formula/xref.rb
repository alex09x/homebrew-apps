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
  version "0.14.13"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.13/xref-v0.14.13-aarch64-apple-darwin.tar.gz"
      sha256 "77851a52e3ec3b13cfd326e474de789217503c42d4bccfadb48ab179d1da9207"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.13/xref-v0.14.13-x86_64-apple-darwin.tar.gz"
      sha256 "65bca4733a26b8e0ecdf1c6d63827b985b8cb3250daa94a0fc3ecb3975efebad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.13/xref-v0.14.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9eff69a4032841fcabfc66201a132ad6eec713e2d8ae3c740c049c5d2e13615"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.13/xref-v0.14.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4293c8d008092c4305d90007cc80bddaf8072652c80af84a7c0ae830a5e63ac7"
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
