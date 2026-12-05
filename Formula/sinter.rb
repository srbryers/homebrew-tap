class Sinter < Formula
  desc "Pure Rust + Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.11.0/sinter-v0.11.0-aarch64-apple-darwin.tar.gz"
  sha256 "eba9dc9b782269296e17a5d6f13f4434f6e191c17d5101a2626a12a210d4eea9"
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
