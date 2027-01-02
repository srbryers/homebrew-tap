class Law < Formula
  desc "Native Rust executable contract and machine-code verifier for AI coding agents"
  homepage "https://github.com/srbryers/law"
  version "2.5.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/law/releases/download/v2.5.0/law-v2.5.0-darwin-arm64.tar.gz"
  sha256 "f27112b42c5a95c834be8a8bd1aba7542f4f9bc9880cc6d22cc66ebdee54930c"

  def install
    bin.install "law"
  end

  test do
    assert_match "law <file.law", shell_output("#{bin}/law --help 2>&1")
  end
end
