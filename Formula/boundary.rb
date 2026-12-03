class Boundary < Formula
  desc "Keeps work apps, folders and websites out of your time off"
  homepage "https://github.com/studiosaltwick/boundary"
  url "https://github.com/studiosaltwick/boundary/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "563945e681b273c2f5e11d8e12e6c1b05389fedd10455c9cfd6adcb5b3b2d9b3"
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
