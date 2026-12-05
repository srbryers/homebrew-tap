class Sinter < Formula
  desc "Pure Rust + Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.10.0/sinter-v0.10.0-aarch64-apple-darwin.tar.gz"
  sha256 "661c33b6dfbbba0aa0de4440c4166e54c112a912347edf3ed0257d05842d9fef"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sinter"
  end

  test do
    assert_match "sinter", shell_output("#{bin}/sinter --help")
  end
end
