class Boundary < Formula
  desc "Keeps work apps, folders and websites out of your time off"
  homepage "https://github.com/studiosaltwick/boundary"
  url "https://github.com/studiosaltwick/boundary/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "9d71ca7091374803a428da060561775087674ca696bdf41b4cec04d8e1f799af"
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
