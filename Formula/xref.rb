# Source of truth for Formula/xref.rb in the alex09x/homebrew-apps tap.
# XRef — Ultra blazing fast binary analysis
# Copyright (c) 2026 Alexander Panasenko
# Contact: alex@prod.codes
# Author: https://prod.codes/about/
# Project: https://github.com/alex09x/xref
# SPDX-License-Identifier: MIT OR Apache-2.0
#
# Rendered and pushed to the tap by .github/workflows/update-homebrew.yml from the published
# prebuilt macOS Apple Silicon and Linux x86_64 release archives. Never builds
# from source, declares no Rust dependency, and never invokes cargo.
class Xref < Formula
  desc "Ultra blazing fast ELF, Mach-O, PE and .NET analysis, pseudo-C, live inspection"
  homepage "https://xrefcode.com"
  version "0.13.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/xref/releases/download/v0.13.4/xref-v0.13.4-aarch64-apple-darwin.tar.gz"
    sha256 "c5a9e7939978969ce4c18bdbcf75f1e5d2c773abbdedbf688cae71c246aab676"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/alex09x/xref/releases/download/v0.13.4/xref-v0.13.4-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "95ca2e0c044cde1c11afd537db82750bfcd09dd350e6ae8d199ea1aa88a22572"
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
