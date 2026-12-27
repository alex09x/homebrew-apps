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
  version "0.14.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.10/xref-v0.14.10-aarch64-apple-darwin.tar.gz"
      sha256 "0fed281b2307ce806953263ede022205b224b1cb6ea14835ab70b82821e0d54a"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.10/xref-v0.14.10-x86_64-apple-darwin.tar.gz"
      sha256 "56487031c2255a446d9befec82910cef1ca14695c86cb618ec1729e248da28c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.10/xref-v0.14.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26965c3afd10a0e3284153081d8254b8901f886dbc8d2a0397a6ba5d41fe8902"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.10/xref-v0.14.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc11d4d9bffbdffc61b7f3083adef1462d89f4ba65f0df759937e8726e27b66c"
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
