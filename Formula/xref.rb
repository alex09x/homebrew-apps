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
  version "0.14.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.15/xref-v0.14.15-aarch64-apple-darwin.tar.gz"
      sha256 "ab65a50c03fa574360cddf944fb8abcaff6ab0429bc433ed085929f0756fa2b8"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.15/xref-v0.14.15-x86_64-apple-darwin.tar.gz"
      sha256 "f1577f8c30358530628d51f7935f1ee4c008f0839791146ffc79be769e8b526e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.15/xref-v0.14.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e472bf14801da2419fa818fdd2f721170c0dc2f03b2ff21631d5566c0bc081e4"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.15/xref-v0.14.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c22860418ec9af08fac51fc410af6b856492a4747c1bcbab5dd3b84a9c0b2a93"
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
