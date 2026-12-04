class Ccdeck < Formula
  desc "Keyboard-driven TUI cockpit for Claude Code sessions"
  homepage "https://github.com/zhendawgfr/ccdeck"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.1/ccdeck-aarch64-apple-darwin.tar.xz"
      sha256 "35126f257e60d8cee3a7f8b3dda71aa4c3704f85d8b7c34abafecd2bdf128e6d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.1/ccdeck-x86_64-apple-darwin.tar.xz"
      sha256 "8a029cb114af5a646941b245ea5a7de966913f5ef7cddc4a11de4b1ba12f55c2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.1/ccdeck-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9d564127fd42b5cc274ef6bfdd12387fcd487b556c611847036b64ba3aca2b42"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhendawgfr/ccdeck/releases/download/v0.1.1/ccdeck-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "40b4c3c23c43a5e4af9e7f22fdf02bf11ce2079dba026b3cc97977c5fcd937da"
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
