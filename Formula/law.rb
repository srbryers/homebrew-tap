class Law < Formula
  desc "Native Rust executable contract and machine-code verifier for AI coding agents"
  homepage "https://github.com/srbryers/law"
  version "2.4.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/law/releases/download/v2.4.1/law-2.4.0-darwin-arm64.tar.gz"
  sha256 "3d0cccf55ab5a11274f2d6a0a0c5a67b2a4e1ab2575a4c1a4acda3ea50383362"

  def install
    bin.install "law"
    bin.install "law-stop-hook.sh"
    bin.install "law-session-hook.sh"
  end

  test do
    assert_match "law <file.law", shell_output("#{bin}/law --help 2>&1")
  end
end
