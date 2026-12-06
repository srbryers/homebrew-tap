class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.21.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.21.0/sinter-v0.21.0-aarch64-apple-darwin.tar.gz"
  sha256 "8f2990b576af04840606008895325f5c237b3d84c76b5468245363dcaee17f90"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
