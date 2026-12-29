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
  version "0.14.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.16/xref-v0.14.16-aarch64-apple-darwin.tar.gz"
      sha256 "a293c0ddfb6b379e227e986491d3ea47ff51e46b848f8201cf4572ce407c62d7"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.16/xref-v0.14.16-x86_64-apple-darwin.tar.gz"
      sha256 "19da49995c85d4f642fce774ce9274fe05e3f59d5a17156273a46a43789a3182"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.16/xref-v0.14.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed23fde928ec8be6a7aa52c4a983a1ab7c9f1ec10a679218bdb6b24e8fd4a911"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.16/xref-v0.14.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43e7caa8a743076eeaac9d0b45df5c98dc5f7888170cbfff3752c65402aea270"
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
