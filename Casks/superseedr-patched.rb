cask "superseedr-patched" do
  version "1.0.18"
  sha256 "15c71141cb25e3bc68804cfbf7cc77638833990062db9abee9e72ee87fe606e4"

  url "https://github.com/sughodke/superseedr/releases/download/pieceassembly-1.0.18/superseedr-1.0.18-pieceassembly1-macos-arm64.tar.gz"
  name "superseedr (patched)"
  desc "BitTorrent Client in your Terminal, with bounded piece assembly"
  homepage "https://github.com/sughodke/superseedr"

  depends_on arch: :arm64

  # Quarantine is stripped on install: the binary is unsigned beyond an ad-hoc
  # linker signature, and Gatekeeper stalls its execution otherwise.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-d", "com.apple.quarantine",
                          "#{staged_path}/superseedr-1.0.18-pieceassembly1-macos-arm64/superseedr"],
                   must_succeed: false
  end

  # A cask rather than a formula: Homebrew treats an un-bottled formula as a
  # source build and refuses when the Command Line Tools are below its minimum,
  # even when the install only copies a prebuilt binary. Casks skip that gate
  # and clear the quarantine attribute for us.
  # No "+" anywhere in this path: superseedr hangs at startup when its own
  # executable path contains one, so the install directory must avoid it.
  binary "superseedr-1.0.18-pieceassembly1-macos-arm64/superseedr"

  caveats <<~EOS
    This installs the same `superseedr` command as the homebrew-core formula.
    Run `brew unlink superseedr` to use this build, and `brew link superseedr`
    to go back to the official one.
  EOS
end
