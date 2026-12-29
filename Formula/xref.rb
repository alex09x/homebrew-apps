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
  version "0.14.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.18/xref-v0.14.18-aarch64-apple-darwin.tar.gz"
      sha256 "351017c306487a57ddb13ae339e231842b84cdabecba0af3b52de38307f07108"
    end
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.18/xref-v0.14.18-x86_64-apple-darwin.tar.gz"
      sha256 "383c5dea55018c08a17499ce0ee60a4680cc44f5c4c3969dbe56323041853899"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alex09x/xref/releases/download/v0.14.18/xref-v0.14.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1746eea65c41fe77ee3eaca5cf0fdd1ffeccd5d83aed6492b64aaf21a14d2582"
    end
    on_arm do
      url "https://github.com/alex09x/xref/releases/download/v0.14.18/xref-v0.14.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbc5f48d1d5af9f48d87c76c2b78c989bf591709a3e6a20dc67785dc58ec38e6"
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
