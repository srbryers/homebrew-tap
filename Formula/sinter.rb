class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 (with Metal 3 fallback) LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.31.1"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.31.1/sinter-v0.31.1-aarch64-apple-darwin.tar.gz"
  sha256 "52331c47ec010ef410ca08e6eddd7ec6bcbbb926e165e892f4938258d8f31c1e"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
