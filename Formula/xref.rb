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
  version "0.14.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.4/xref-v0.14.4-aarch64-apple-darwin.tar.gz"
      sha256 "0efa55704cee7e9af4be30a278d9f5d6838620399bde32f722ad260a2fac9302"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.4/xref-v0.14.4-x86_64-apple-darwin.tar.gz"
      sha256 "ff6632390be37848b6d386c9c60cb4115547e95f10773ad4dc6888eb8851aeda"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.4/xref-v0.14.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97a1bb4a947ccedea011becc362b59586647b0644548914d794b11059f89cb45"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.4/xref-v0.14.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17029c1da3a04d38f726abca0c56fc690e641bcfe27d5ca863705e9a2de71a39"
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
