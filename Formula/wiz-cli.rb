class WizCli < Formula
  desc "Mediawiz unified CLI — setup, login, start, stop, encrypt, monitor"
  homepage "https://github.com/Mediawiz-LLC/rest-services-mono"
  url "https://github.com/Mediawiz-LLC/homebrew-wiz-cli/releases/download/wiz-v1.0.3/wiz-1.0.3-macos.tar.gz"
  sha256 "c928cbf34d14fc8dead425c942df6a7fb6a82cb5dcb963afc315929bafe4953f"
  version "1.0.3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"wiz").write("#!/usr/bin/env node\nrequire('#{libexec}/main.js');\n")
    chmod 0755, bin/"wiz"
  end

  test do
    system "#{bin}/wiz", "--help"
  end
end
