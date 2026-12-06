class Sinter < Formula
  desc "Pure Rust + Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.15.0/sinter-v0.15.0-aarch64-apple-darwin.tar.gz"
  sha256 "278239331711d8da2d04e3a697fad9f123eb18379f8ccbb32a2b1cc79a962082"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter", shell_output("#{bin}/sinter --help")
  end
end
