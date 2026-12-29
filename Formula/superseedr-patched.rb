class SuperseedrPatched < Formula
  desc "BitTorrent Client in your Terminal (patched: bounded piece assembly)"
  homepage "https://github.com/sughodke/superseedr"
  version "1.0.18"
  license "GPL-3.0-or-later"

  # Prebuilt rather than built from source: Homebrew refuses to compile when the
  # Command Line Tools are below its minimum, which has nothing to do with this
  # program. The binary is a native arm64 build of the tag below.
  url "https://github.com/sughodke/superseedr/releases/download/pieceassembly-1.0.18/superseedr_1.0.18%2Bpieceassembly1_macos-arm64.tar.gz"
  sha256 "7d8aba5d668b2d1b7d832c16a61b90547ba4e46b35db23662e616f7ff6418b92"

  depends_on :macos
  depends_on arch: :arm64

  # Installs the same `superseedr` binary as homebrew-core's formula.
  # `brew unlink superseedr` before installing, `brew link superseedr` to go back.
  conflicts_with "superseedr", because: "both install a superseedr binary"

  def install
    bin.install "superseedr"
    prefix.install "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/superseedr --version")
  end
end
