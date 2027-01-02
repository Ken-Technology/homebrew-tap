# kenso 0.1.449, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.449"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.449/kenso-0.1.449-darwin-arm64.tar.gz"
      sha256 "441638829246c907655a9b66739d0bb56094de7370075c376a4747d43fec2372"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.449/kenso-0.1.449-darwin-x64.tar.gz"
      sha256 "c59b67b8a92d07c96183c7e2dc2382bfbc3a000272ae6b99ce00d91821eff9d2"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.449/kenso-0.1.449-linux-arm64.tar.gz"
      sha256 "fe83387ad8e6f7a755939cf166978e1504e9a88351b3a242dc7798de8031631a"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.449/kenso-0.1.449-linux-x64.tar.gz"
      sha256 "75bf0fd21526bf7bdb9eb29f79c6ac3d285855ddc14e60f49eec6cabfcf7d4e9"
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
