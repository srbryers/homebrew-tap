class Sinter < Formula
  desc "Metal 4 persistent LLM inference engine for Apple Silicon"
  homepage "https://github.com/srbryers/sinter"
  url "https://github.com/srbryers/sinter/releases/download/v0.1.3/sinter-v0.1.3-aarch64-apple-darwin.tar.gz"
  version "0.1.3"
  sha256 "85301903701481e103cfacbdeca376d480906495055fa6fccb2ee11569247775"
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
        sinter serve mlx-community/Qwen4-35B-A3B-4bit-text \\
          --mtp mlx-community/Qwen4-35B-A3B-oQ4e-mtp \\
          --port 8089
    EOS
  end

  test do
    assert_match "Metal 4 persistent LLM inference engine", shell_output("#{bin}/sinter --help")
  end
end
