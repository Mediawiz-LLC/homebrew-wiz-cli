class WizCli < Formula
  desc "MediaWiz developer CLI — manage products, branches, builds, and deployments"
  homepage "https://github.com/mediawiz/wiz-cli"
  url "https://github.com/Mediawiz-LLC/wiz-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "262e7d41c4cb3ef64ee8125b1c5bc7693d34119d97092faac5aa3b55dce30c12"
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
    assert_match "0.1.0", shell_output("#{bin}/wiz --version")
  end
end
