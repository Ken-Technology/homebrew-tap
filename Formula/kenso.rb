# kenso 0.1.297, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.297"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.297/kenso-0.1.297-darwin-arm64.tar.gz"
      sha256 "82a026e8c3fb16cb0db6304c1876dcd6c64f3d7db049d34b078fb3dcd25ba805"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.297/kenso-0.1.297-darwin-x64.tar.gz"
      sha256 "b9016206dbfd8ded8039b35e1a33e0b4cc2785814bbf1678f3dbd3c558dd5cf9"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.297/kenso-0.1.297-linux-arm64.tar.gz"
      sha256 "fbd850400b62cea39bb5ce755671ee7b40aff169bb5ef1755b36948b5b8c2795"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.297/kenso-0.1.297-linux-x64.tar.gz"
      sha256 "c94302597b3969f6ca33ca23eb6a526006a4359863914054bd6b2341e2afb799"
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
