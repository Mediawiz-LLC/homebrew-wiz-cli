class WizCli < Formula
  desc "MediaWiz developer CLI — manage products, branches, builds, and deployments"
  homepage "https://github.com/mediawiz/wiz-cli"
  url "https://github.com/Mediawiz-LLC/wiz-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "8e0690841124df629e9674f2fc61d5d913339c272d491621138756b5dce54ce7"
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
