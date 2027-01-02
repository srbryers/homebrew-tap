class Law < Formula
  desc "Native Rust executable contract and machine-code verifier for AI coding agents"
  homepage "https://github.com/srbryers/law"
  version "2.6.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/law/releases/download/v2.6.0/law-v2.6.0-darwin-arm64.tar.gz"
  sha256 "60350618853e9e600d6c5c6d2dbaa1fc1dafdb40c9ce9299a52ddac7387290cd"

  def install
    bin.install "law"
  end

  test do
    assert_match "law <file.law", shell_output("#{bin}/law --help 2>&1")
  end
end
