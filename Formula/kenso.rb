# kenso 0.1.280, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.280"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.280/kenso-0.1.280-darwin-arm64.tar.gz"
      sha256 "9fa6bf49754f65d996f0cfac81538184bc7f01b3a57ccc81933cd637b25e61d8"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.280/kenso-0.1.280-darwin-x64.tar.gz"
      sha256 "58db01266ca4dd711fafde2a82c7efe4124d6942adfc86f100b97c75d103946d"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.280/kenso-0.1.280-linux-arm64.tar.gz"
      sha256 "43586ec066eb66d67cbd6c30198c2f051286432cb5d16fe93712c25cfad2935c"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.280/kenso-0.1.280-linux-x64.tar.gz"
      sha256 "63c9496b10a79f5ac010dfb88a6766a050bc9332f6d841193ad588ee107c81a5"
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
