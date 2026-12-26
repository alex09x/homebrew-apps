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
  version "0.14.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.6/xref-v0.14.6-aarch64-apple-darwin.tar.gz"
      sha256 "1d9be50b7930ebd14924d418bea814d28d21e98c28735e164725476658ff57eb"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.6/xref-v0.14.6-x86_64-apple-darwin.tar.gz"
      sha256 "ea0acbdfead02603a8f9b5c09ba5f55f7139c6e4401b3d0fbd1e1ebf87046e77"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.6/xref-v0.14.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d29164663a298b3ac9c89933775f1b40ca703575dac9f6d357cf37e0977c37ea"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.6/xref-v0.14.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cef369b3336e2a962e562829e71bfaa1964a766bc8baecbe8f6d1c32ed0d4e5c"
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
