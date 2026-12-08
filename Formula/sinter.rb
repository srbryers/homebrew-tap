class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 (with Metal 3 fallback) LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.28.1"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.28.1/sinter-v0.28.1-aarch64-apple-darwin.tar.gz"
  sha256 "b1d43285b5e653b84803a8d4086a936e99d39aeaeb4028af162eb7de4b5ab469"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
