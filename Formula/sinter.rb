class Sinter < Formula
  desc "Pure Rust + Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.12.0/sinter-v0.12.0-aarch64-apple-darwin.tar.gz"
  sha256 "90779b7bb59a75ea245eda1c654989df78247565fb04d21f76e5e70bcc2a22f4"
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
