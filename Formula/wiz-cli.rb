class WizCli < Formula
  desc "Mediawiz unified CLI — setup, login, start, stop, encrypt, monitor"
  homepage "https://github.com/Mediawiz-LLC/rest-services-mono"
  url "https://github.com/Mediawiz-LLC/rest-services-mono/releases/download/wiz-v1.0.1/wiz-wiz-v1.0.1-macos.tar.gz"
  sha256 "af5735bdafe907c1b16abb04a071d7248de9f14da98c09eea638048f131d0b12"
  version "1.0.1"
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
