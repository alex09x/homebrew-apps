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
  version "0.14.17"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.17/xref-v0.14.17-aarch64-apple-darwin.tar.gz"
      sha256 "3ccea1f9341a72adc5ba9b10bb9422022c9c1c54291b7aa6ef3d9fc11657cbf1"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.17/xref-v0.14.17-x86_64-apple-darwin.tar.gz"
      sha256 "5802939fe14eddfb9cf406c97be415baeed95937233dba8e9add7df7611d4d7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.17/xref-v0.14.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70867cd5ebe1fba6c59fac74ed4cc4cd0e904db67acba5660da54baf306bf2ba"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.17/xref-v0.14.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fae68c8d9f363aa497f39f60b21bc0d916b899d08bf5a92c71c81ac701b45eaa"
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
