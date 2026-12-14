class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 (with Metal 3 fallback) LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.32.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.32.0/sinter-v0.32.0-aarch64-apple-darwin.tar.gz"
  sha256 "18065196751dad065655d192859fcf25b901553cee0212c33dc11964642555ae"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
