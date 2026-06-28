class WizCli < Formula
  desc "Mediawiz unified CLI — setup, login, start, stop, encrypt, monitor"
  homepage "https://github.com/Mediawiz-LLC/rest-services-mono"
  url "https://github.com/Mediawiz-LLC/homebrew-wiz-cli/releases/download/wiz-v1.0.4/wiz-1.0.4-macos.tar.gz"
  sha256 "8b3b545da5049a814582347cf72373ab29786135e8622d2051e3226c01ee8a88"
  version "1.0.4"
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
