# kenso 0.1.355, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.355"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.355/kenso-0.1.355-darwin-arm64.tar.gz"
      sha256 "38c58f6511470dfc695c6b51acf7a4d9fb9313dbcb4d8c21c36322ce0b113fed"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.355/kenso-0.1.355-darwin-x64.tar.gz"
      sha256 "33a631d2a2a04d3c9a7171838f446edf975e4fefbb717bbb0bc2b6f4ab91de85"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.355/kenso-0.1.355-linux-arm64.tar.gz"
      sha256 "22d558ffeeffb8e4e0fe123a4dc26e71a9b799e68f464ad7dd1f8ea9c2ef4bb1"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.355/kenso-0.1.355-linux-x64.tar.gz"
      sha256 "4d447b0f50966bb021438e6f88d7190a75319ce4e213108d380cf1954ed0a13c"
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
