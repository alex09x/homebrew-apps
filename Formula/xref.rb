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
  version "0.14.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.1/xref-v0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "d348afb7b4004defaefc6ebd0468fdb66df0f0c17a9c9ab4569b222734e5600c"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.1/xref-v0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "6c7c4b3f9f145ea2bf7e1ea6b77b12ea1e2888d13576f037d78fbe412e22bea5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.1/xref-v0.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b3af89f502152d17f8beafac6bd492f45bddee2ffb1a35d586182b936e07061"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.1/xref-v0.14.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "affe1f20734388cff7462254fcaf869993c7b1f7b99409b93968c44d5db7af71"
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
