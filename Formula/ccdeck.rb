class Ccdeck < Formula
  desc "Keyboard-driven TUI cockpit for Claude Code sessions"
  homepage "https://github.com/zhendawgfr/ccdeck"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.0/ccdeck-aarch64-apple-darwin.tar.xz"
      sha256 "e7ddad2fbe9ae8c9d5ab7eb879b1d591bf38fe4f88f60fbe26e0e3083c07d07e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.0/ccdeck-x86_64-apple-darwin.tar.xz"
      sha256 "bffd8654a19f22ef389f65854bb0faafa49dc73cd3ee1fb31d7c6fa46f0faecd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.0/ccdeck-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5c39ce5532801155fb1476ae7aaf5b0786142cff1dc1af4f377c1b5eca6baec5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.0/ccdeck-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "873d90ad7f66e59520e25a27fb5d14ff52ad9d11c058fc0e3d012e3b785ccc7d"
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
