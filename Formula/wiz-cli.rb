class WizCli < Formula
  desc "MediaWiz developer CLI — manage products, branches, builds, and deployments"
  homepage "https://github.com/mediawiz/wiz-cli"
  url "https://github.com/mediawiz/wiz-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "REPLACE_WITH_SHA256_AFTER_FIRST_RELEASE"
  license "UNLICENSED"

  depends_on "node"
  depends_on "gh"

  def install
    system "npm", "install", "--production", "--ignore-scripts"
    bin.install "bin/wiz.js" => "wiz"
    chmod 0755, bin/"wiz"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/wiz --version")
  end
end
