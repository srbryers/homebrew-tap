class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.24.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.24.0/sinter-v0.24.0-aarch64-apple-darwin.tar.gz"
  sha256 "85f961ead5b0093ea4b6090ebca3754044c2f1678b0112142e9cdf7726c1b6c7"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
