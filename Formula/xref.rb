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
  version "0.14.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.9/xref-v0.14.9-aarch64-apple-darwin.tar.gz"
      sha256 "cca51424d21c9709ed572634d5bcf3d9b41abb29402680a286092f9937e328df"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.9/xref-v0.14.9-x86_64-apple-darwin.tar.gz"
      sha256 "6bfcaacd8f25a788c949a2bd5d2c6ee242c6827b41167de2e77b5041e452dde8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.9/xref-v0.14.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4381a25232055388c00b51c8878c51e88d8126b45b7e9fbd5823f4dcc15a5471"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.9/xref-v0.14.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "035671e2441e950dda2d588f608246b4a85e86367b31514345464b1a17eef3f9"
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
