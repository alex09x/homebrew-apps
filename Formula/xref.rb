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
  version "0.14.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.2/xref-v0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "8761771aa13bd5f82172e14417c925fe3197fad69bc8daaa4bed6369683bace4"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.2/xref-v0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "bb1ab4d2e21a254a7f9172175b687561fea6bb90663906e2a7de2b7ff2d07a78"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.2/xref-v0.14.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76ef1f43a3877c9989067f52e441c794784ae0ef1da6f1b3d60a58efe866ea44"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.2/xref-v0.14.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "853733ac3b5028d91e40bf00a74dd1df45bd5c64cefa411bfc318f4807ee0c97"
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
