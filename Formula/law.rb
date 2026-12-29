class Law < Formula
  desc "Native Rust executable contract and machine-code verifier for AI coding agents"
  homepage "https://github.com/srbryers/law"
  version "2.0.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/srbryers/law/releases/download/v2.0.0/law-2.0.0-darwin-arm64.tar.gz"
  sha256 "e709422028866c5cbeb8dbc43a2f69946fdf6b1afcf5613b6d0a46fa9d7f10a1"

  def install
    bin.install "law"
    bin.install "law-stop-hook.sh"
    bin.install "law-session-hook.sh"
  end

  test do
    assert_match "law <file.law>", shell_output("#{bin}/law --help 2>&1")
  end
end
