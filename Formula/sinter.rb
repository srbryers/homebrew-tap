class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.20.1"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.20.1/sinter-v0.20.1-aarch64-apple-darwin.tar.gz"
  sha256 "0bc6db9c29489954d2d77a5dc63fd780d5dfda041c67b08d6126165cf53422d5"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
