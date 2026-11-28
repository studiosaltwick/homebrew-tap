class Boundary < Formula
  desc "Keeps work apps, folders and websites out of your time off"
  homepage "https://github.com/saltwickstudio/boundary"
  url "https://github.com/saltwickstudio/boundary/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "eebc16910ad116f301cf2f1d27a3c5d4a46f34626ec2fb1a4842cb76898a11cf"
  license "CC0-1.0"

  depends_on macos: :sonoma

  def install
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "./scripts/build.sh"
    prefix.install "build/Boundary.app", "build/BoundaryAgent.app"
    bin.install "scripts/boundary"
  end

  def caveats
    <<~EOS
      To finish setting up Boundary, run:
        sudo boundary install

      To remove it later (this unblocks everything first):
        sudo boundary uninstall
    EOS
  end

  test do
    assert_match "install", shell_output("#{bin}/boundary help")
  end
end
