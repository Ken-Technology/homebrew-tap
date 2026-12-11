# kenso 0.1.278, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.278"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.278/kenso-0.1.278-darwin-arm64.tar.gz"
      sha256 "4ccdc520b30c9d52f8c7239597df020e775d5a2b9905fa2f03c192e4d9b9a6dc"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.278/kenso-0.1.278-darwin-x64.tar.gz"
      sha256 "c7454805a45bc7aafb98f8ad438003c412b90421a90c5944ec700790423319f6"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.278/kenso-0.1.278-linux-arm64.tar.gz"
      sha256 "cc1a2256fbf2a1c4eddd4c0dfd79d9fcbe5cc70815ac3ea212f8d644fa78c531"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.278/kenso-0.1.278-linux-x64.tar.gz"
      sha256 "e8a8742bf716a8209241e68da920abbecf4e1bffd9db48ab0da907d4757eb0a3"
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
