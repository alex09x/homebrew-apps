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
  version "0.14.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.14/xref-v0.14.14-aarch64-apple-darwin.tar.gz"
      sha256 "e71b51f680514b8529ccd36930b2062ad0867ad479b9c8d3207ff44382e3b3cf"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.14/xref-v0.14.14-x86_64-apple-darwin.tar.gz"
      sha256 "489776eec34aea3967035dbe273620c0ddbb9d5322ad6fce63377107962f1e72"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.14/xref-v0.14.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e785f524af0fd1021ac8cbc4d926313efa32d877814aa33927f7d09788774b4b"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.14/xref-v0.14.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ac1392342aae6471130494e5fd950204f399cc402d3cf9bff72c5931c4206d4"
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
