class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.22.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.22.0/sinter-v0.22.0-aarch64-apple-darwin.tar.gz"
  sha256 "2e9829b5e5d9e0d22608c5b4a756f976ce4aa8519ce2fbd4187e166f10b0c0ed"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
