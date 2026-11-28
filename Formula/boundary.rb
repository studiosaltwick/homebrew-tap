class Boundary < Formula
  desc "Keeps work apps, folders and websites out of your time off"
  homepage "https://github.com/studiosaltwick/boundary"
  url "https://github.com/studiosaltwick/boundary/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "94897185a45363617b4eb3dd86d3fb36989fd30c15a5934b021a0708e9903946"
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
