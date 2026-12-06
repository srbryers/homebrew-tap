class Sinter < Formula
  desc "Pure Rust + Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.14.0/sinter-v0.14.0-aarch64-apple-darwin.tar.gz"
  sha256 "5eda739e65e16669e30d9ecf56f2ab068119cd1b4acd20f1362c8598d3c348ac"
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
