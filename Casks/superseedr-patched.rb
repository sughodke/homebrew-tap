cask "superseedr-patched" do
  version "1.0.18"
  sha256 "7d8aba5d668b2d1b7d832c16a61b90547ba4e46b35db23662e616f7ff6418b92"

  url "https://github.com/sughodke/superseedr/releases/download/pieceassembly-1.0.18/superseedr_1.0.18%2Bpieceassembly1_macos-arm64.tar.gz"
  name "superseedr (patched)"
  desc "BitTorrent Client in your Terminal, with bounded piece assembly"
  homepage "https://github.com/sughodke/superseedr"

  depends_on arch: :arm64

  # A cask rather than a formula: Homebrew treats an un-bottled formula as a
  # source build and refuses when the Command Line Tools are below its minimum,
  # even when the install only copies a prebuilt binary. Casks skip that gate
  # and clear the quarantine attribute for us.
  binary "superseedr_1.0.18+pieceassembly1_macos-arm64/superseedr"

  caveats <<~EOS
    This installs the same `superseedr` command as the homebrew-core formula.
    Run `brew unlink superseedr` to use this build, and `brew link superseedr`
    to go back to the official one.
  EOS
end
