# kenso 0.1.245, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.245"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.245/kenso-0.1.245-darwin-arm64.tar.gz"
      sha256 "13bec190e72fda9a88be46692a091b0512e8aa5efe746861e1b7be0ac08f826c"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.245/kenso-0.1.245-darwin-x64.tar.gz"
      sha256 "ed2c0ef51b0bbdfb7542f252678cf040ea3d179b59e101a13c7c828557008150"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.245/kenso-0.1.245-linux-arm64.tar.gz"
      sha256 "fdee7e12dc5bf0735dbdd5a5678f2b12323a1bb79d634872d7fee47328d10540"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.245/kenso-0.1.245-linux-x64.tar.gz"
      sha256 "b55f0fcffa20bf0317f2eff8a47d866ce5e02f94aaf6bf925812320be85bed29"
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
