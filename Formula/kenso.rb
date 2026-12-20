# kenso 0.1.325, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.325"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.325/kenso-0.1.325-darwin-arm64.tar.gz"
      sha256 "2257d118e768fd87e0f81584126528eb2078970d75cd76306490a956d0fb5136"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.325/kenso-0.1.325-darwin-x64.tar.gz"
      sha256 "1879cfa3b74c9434b5cf42e6024099d241b522e0c49c34ae16bc09a1f34c1e96"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.325/kenso-0.1.325-linux-arm64.tar.gz"
      sha256 "e2a9f24cd83792d4ca7c7ebd5e9fa38b0e924c6ff656270b29069584a4dc9d9b"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.325/kenso-0.1.325-linux-x64.tar.gz"
      sha256 "6264a2231e0dc174cf25b178f55d2c0b0ca82bde1f1df99170e37e5089e77c04"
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
