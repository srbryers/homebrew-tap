class Sinter < Formula
  desc "Pure Rust + Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.9.0/sinter-v0.9.0-aarch64-apple-darwin.tar.gz"
  sha256 "bbcdb19cfd539886a5611f358bdc06306ece928f7e634eb841f3dec598479730"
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
