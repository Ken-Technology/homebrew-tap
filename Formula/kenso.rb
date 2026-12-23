# kenso 0.1.350, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.350"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.350/kenso-0.1.350-darwin-arm64.tar.gz"
      sha256 "b64c7b5655294dacc364cf8dfdb961c115d708fbcf4a523e34798e2b92d79e1f"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.350/kenso-0.1.350-darwin-x64.tar.gz"
      sha256 "932e40e414647c6e9434b294c89547f1f886ed231424eaa1d224a5b92750bed9"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.350/kenso-0.1.350-linux-arm64.tar.gz"
      sha256 "5334e298479fdbf4195b7b1049ce5a29be8d980d23871c0744c0480a3f94a01b"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.350/kenso-0.1.350-linux-x64.tar.gz"
      sha256 "7413316efffede38bfab293ee86f5c6f9c3b1508f1c377046a359d7013e9805e"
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
