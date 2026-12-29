class SuperseedrPatched < Formula
  desc "BitTorrent Client in your Terminal (patched: bounded piece assembly)"
  homepage "https://github.com/sughodke/superseedr"
  url "https://github.com/sughodke/superseedr/archive/refs/tags/pieceassembly-1.0.18.tar.gz"
  sha256 "2b66f3a99e5172c7380cb46dea09a5d3cb71b990fd50e7755ad13d74248d0ec2"
  license "GPL-3.0-or-later"
  version "1.0.18"
  head "https://github.com/sughodke/superseedr.git", branch: "feat/peer-value-density"

  # Installs the same `superseedr` binary as homebrew-core's formula.
  # `brew unlink superseedr` before installing, `brew link superseedr` to go back.
  conflicts_with "superseedr", because: "both install a superseedr binary"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/superseedr --version")
  end
end
