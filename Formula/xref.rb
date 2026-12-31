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
  version "0.14.19"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.19/xref-v0.14.19-aarch64-apple-darwin.tar.gz"
      sha256 "702109a0c2c1f0e3506b3d25315e1f7a9c3f0d4a01ac46a03e6c4c2dbb4de7e5"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.19/xref-v0.14.19-x86_64-apple-darwin.tar.gz"
      sha256 "7b1ab53d46941cdaab4a2f4759b7fd830f89816606aae30bb039f5c346b99dc0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.19/xref-v0.14.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "340891b802ee945c4276e22d8a9639c883f13efdf6cffb8dc8c25185a2e61aaa"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.19/xref-v0.14.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d84074d58670a47441c705ca42e0d502d204f60b5f696352e6f092bfd515bf7a"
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
