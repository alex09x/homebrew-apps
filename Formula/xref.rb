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
  version "0.14.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.8/xref-v0.14.8-aarch64-apple-darwin.tar.gz"
      sha256 "ce74e00cf156b105c671dd9e8319c448fbe1e26097d694905f03aa72fd3b18af"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.8/xref-v0.14.8-x86_64-apple-darwin.tar.gz"
      sha256 "876c9d909d4a0daeea9cf739ca1cfe52d15220dfd622701864d1fd4c3010cd01"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.8/xref-v0.14.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e74bed3cbbf549da591a06f422275a4426e2eeeb19ec204bb36282d07869e230"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.8/xref-v0.14.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da23f093812be4f3b15dc2491addb7db2b238bbde19e682307424337031af060"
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
