class WizCli < Formula
  desc "Mediawiz unified CLI — setup, login, start, stop, encrypt, monitor"
  homepage "https://github.com/Mediawiz-LLC/rest-services-mono"
  url "https://github.com/Mediawiz-LLC/homebrew-wiz-cli/releases/download/wiz-v1.0.3/wiz-1.0.3-macos.tar.gz"
  sha256 "708541b950c24d0de29c228ad05bfe5491a8163bc2590df47119622a1823df8e"
  version "1.0.3"
  license "MIT"

  depends_on "node"

  def install
    prefix.install "dist"
    (bin/"wiz").write("#!/usr/bin/env node\nrequire('#{prefix}/dist/main');\n")
    chmod 0755, bin/"wiz"
  end

  test do
    system "#{bin}/wiz", "--help"
  end
end
