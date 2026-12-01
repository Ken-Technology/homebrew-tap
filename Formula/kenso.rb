# kenso 0.1.222, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.222"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.222/kenso-0.1.222-darwin-arm64.tar.gz"
      sha256 "a15d6e92dae82fc42c3aed56e2fbc3d248fe256f9843351ffa12e8b15e59cc0c"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.222/kenso-0.1.222-darwin-x64.tar.gz"
      sha256 "357051a3276e8c3718a742b73e2b8bb638416526d5f35b730ce8b190e51baf13"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.222/kenso-0.1.222-linux-arm64.tar.gz"
      sha256 "3a15f655c68cefc378eb256f29a5c7852d60af021fb602f14408a23bd4c612f9"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.222/kenso-0.1.222-linux-x64.tar.gz"
      sha256 "272ac584cc1cc9ba59c92d45940cfe33f9ad4ba7d96799209efced2f5b88d4fb"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/kenso"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/kenso --version").strip
  end
end
