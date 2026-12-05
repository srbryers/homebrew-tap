class Sinter < Formula
  desc "Pure Rust + Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.13.0/sinter-v0.13.0-aarch64-apple-darwin.tar.gz"
  sha256 "160d9e1b5ea6cb1115927bc15a9d410e8757c92e1b52223e287af684c14113e5"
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
