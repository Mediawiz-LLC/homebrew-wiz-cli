class WizCli < Formula
  desc "MediaWiz developer CLI — manage products, branches, builds, and deployments"
  homepage "https://github.com/mediawiz/wiz-cli"
  url "https://github.com/Mediawiz-LLC/wiz-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "f731ffc5901e60a58837303d1487bc8d396f531cae2701266a016b8a292335af"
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
