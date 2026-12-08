class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 (with Metal 3 fallback) LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.28.2"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.28.2/sinter-v0.28.2-aarch64-apple-darwin.tar.gz"
  sha256 "c122048f7fa3649dd83a4eb1935f5e9e2dcd69e1fec4d65f57c26c13fa1de99a"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
