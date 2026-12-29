class Law < Formula
  desc "Native Rust executable contract and machine-code verifier for AI coding agents"
  homepage "https://github.com/srbryers/law"
  version "2.1.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/law/releases/download/v2.1.0/law-2.1.0-darwin-arm64.tar.gz"
  sha256 "ad82a2684abb1cc22f822d2f337fbda1764a60999dc9b8a3ebc3d0974a9d0cd9"

  def install
    bin.install "law"
    bin.install "law-stop-hook.sh"
    bin.install "law-session-hook.sh"
  end

  test do
    assert_match "law <file.law>", shell_output("#{bin}/law --help 2>&1")
  end
end
