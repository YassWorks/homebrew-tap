class Kubelint < Formula
  desc "A fast, friendly linter for Kubernetes manifests."
  homepage "https://github.com/YassWorks/kubelint"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YassWorks/kubelint/releases/download/v0.37.0/kubelint-aarch64-apple-darwin.tar.gz"
      sha256 "c8e74d1389614b949e6dbea066b1c3976beb4bad91b6ddc6a20a4fad3f2c71db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YassWorks/kubelint/releases/download/v0.37.0/kubelint-x86_64-apple-darwin.tar.gz"
      sha256 "408c8cc715d451659aaa239edfce91fe3cefd1a52b6948c6b7cb5ac9493692a5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YassWorks/kubelint/releases/download/v0.37.0/kubelint-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b99c6954d28fccff0e7a1f197480a74c231f8d3377643e0f4cb157d6f99cac5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YassWorks/kubelint/releases/download/v0.37.0/kubelint-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16df5652ce97e367af23447a3720812204ac8389230a15ea6c593696e8fd1028"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "kubelint"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "kubelint"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "kubelint"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "kubelint"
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
