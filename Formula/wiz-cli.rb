class WizCli < Formula
  desc "MediaWiz developer CLI — manage products, branches, builds, and deployments"
  homepage "https://github.com/mediawiz/wiz-cli"
  url "https://github.com/Mediawiz-LLC/wiz-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "a3a9eb59a843757dac459e52f6d7d31bd23d3c3a4159b84f98d2cacdb3bdbc59"
  license "UNLICENSED"

  depends_on "node"
  depends_on "yarn"
  depends_on "gh"

  def install
    system "yarn", "install", "--production", "--frozen-lockfile"
    libexec.install Dir["*"]
    (bin/"wiz").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/wiz.js" "$@"
    SH
    chmod 0755, bin/"wiz"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/wiz --version")
  end
end
