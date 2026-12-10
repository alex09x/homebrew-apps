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
  version "0.13.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/alex09x/xref/releases/download/v0.13.2/xref-v0.13.2-aarch64-apple-darwin.tar.gz"
    sha256 "5b2edfe82baa9a71526ddcd079057c49baa2cafc568911bef65d0ddcae9c9751"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/alex09x/xref/releases/download/v0.13.2/xref-v0.13.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8bede4fb354e3893a59de8923b8379e613cc17adefa5cdad77e0194a26b45840"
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
