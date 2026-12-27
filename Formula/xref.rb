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
  version "0.14.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.7/xref-v0.14.7-aarch64-apple-darwin.tar.gz"
      sha256 "2a02d61ed6b27e2ffe739321d4f64f256cfa8240ce4f1ef23a08904749d7072c"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.7/xref-v0.14.7-x86_64-apple-darwin.tar.gz"
      sha256 "25971d3b781bd9ce17b18c8917ca2684c7c15f8a08b2751a8f0712c9e376bafb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.7/xref-v0.14.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c2a77bd6e0fd1e4917336d3b7a5e105daef1aba2428cfd18e45b591b5e0bb35"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.7/xref-v0.14.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96d46cac7895129e0f282a44e281794bbffd20d933a05bff58830fa385ecd722"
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
