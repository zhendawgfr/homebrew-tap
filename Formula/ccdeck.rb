class Ccdeck < Formula
  desc "Keyboard-driven TUI cockpit for Claude Code sessions"
  homepage "https://github.com/zhendawgfr/ccdeck"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.2/ccdeck-aarch64-apple-darwin.tar.xz"
      sha256 "e4763a34274ecee4483bd3d52e7512cfb3ae4435558d063fede05856141b4f86"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.2/ccdeck-x86_64-apple-darwin.tar.xz"
      sha256 "683269553c3cbfd80e4471788056335485a2a2def6567f7cf29c02da1a1f48dd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.2/ccdeck-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ad550b28e7cf6cd09c5beabca02869aca12fb2929c86b0564195ba0d02e14a1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.2/ccdeck-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1719dd8987b15098ad52175e44f04eaacbb06a7193fc2c16d23a1e3e92a1eb9f"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "ccdeck"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ccdeck"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ccdeck"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ccdeck"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
