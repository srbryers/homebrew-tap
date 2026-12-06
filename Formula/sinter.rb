class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.17.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.17.0/sinter-v0.17.0-aarch64-apple-darwin.tar.gz"
  sha256 "2c4b9f4e02156309f8891cb4dc115cfb16d721984afe0767ba5fb3204387dc04"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
