class Sinter < Formula
  desc "Pure Rust and hand-fused Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  version "0.18.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/sinter/releases/download/v0.18.0/sinter-v0.18.0-aarch64-apple-darwin.tar.gz"
  sha256 "2578c7c6f8d83849fd3fa3b0e4f03b899bac9f5ab50ee2aededb358e0afa8ff8"

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter serve", shell_output("#{bin}/sinter --help")
  end
end
