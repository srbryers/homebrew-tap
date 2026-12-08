class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 (with Metal 3 fallback) LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.26.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.26.0/sinter-v0.26.0-aarch64-apple-darwin.tar.gz"
  sha256 "43529a7a3ae412827e90aa27aeb66144657b3cd8bcf550eaf90e83143e5159ab"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
