class Sinter < Formula
  desc "Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.7.0/sinter-v0.7.0-aarch64-apple-darwin.tar.gz"
  version "0.7.0"
  sha256 "2be5d36649d4e2021480355c4828b452ac3a84ab45fe861c6459e84e3eec60ca"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "sinter"
  end

  def caveats
    <<~EOS
      sinter requires Apple Silicon with macOS 26 / Metal 4 runtime.

      Quick start (Qwen4-35B-A3B with 484 MB auto-extracted MTP head):
        sinter serve mlx-community/Qwen4-35B-A3B-4bit-text \
          --mtp mlx-community/Qwen4-35B-A3B-oQ4e-mtp \
          --port 8089
    EOS
  end

  test do
    assert_match "Metal 4 persistent LLM inference engine", shell_output("#{bin}/sinter --help")
  end
end
