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
  version "0.14.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.11/xref-v0.14.11-aarch64-apple-darwin.tar.gz"
      sha256 "9eedab4410ccf23cf9f82ada21910557a89a334e0ee963a55eb11b0d6a4ebb9a"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.11/xref-v0.14.11-x86_64-apple-darwin.tar.gz"
      sha256 "85aaffb4aba43857427e769359d771b8f955395dd43fdc3fb1aab393e17477a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.11/xref-v0.14.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "612faa9ef12b46b6c636aea47c32eccdda57b788eab8919b089fc7de725dae1f"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.11/xref-v0.14.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08cc31359f0e227898bdfaca25e85e5ea53e4d94d02daa9964ab0248c0a4dbcf"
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
