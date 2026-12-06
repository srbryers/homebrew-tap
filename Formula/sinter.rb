class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.18.1"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.18.1/sinter-v0.18.1-aarch64-apple-darwin.tar.gz"
  sha256 "ecf0c573b94c95526331334e2a7502e25908d00c6cacf34ea2049c6cc0abfbae"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
