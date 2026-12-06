class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.19.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.19.0/sinter-v0.19.0-aarch64-apple-darwin.tar.gz"
  sha256 "a718e2e06f9cb4cc4482ec65eff0ecea6b595379eacd04657be0335adf7451a4"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
