class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.20.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.20.0/sinter-v0.20.0-aarch64-apple-darwin.tar.gz"
  sha256 "a589456cf6eeea02f05a2eacce8e2e59e88096abf0dea50ee5f93f0201d65b32"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
