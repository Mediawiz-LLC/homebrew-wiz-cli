class WizCli < Formula
  desc "Mediawiz unified CLI — setup, login, start, stop, encrypt, monitor"
  homepage "https://github.com/Mediawiz-LLC/rest-services-mono"
  url "https://github.com/Mediawiz-LLC/homebrew-wiz-cli/releases/download/wiz-v1.0.2/wiz-1.0.2-macos.tar.gz"
  sha256 "6619dcee7481534cbf46eb1c0db4a5ac3ec9cf7265695d8b6046cc54219ced0a"
  version "1.0.2"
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
