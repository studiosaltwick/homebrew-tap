class Boundary < Formula
  desc "Keeps work apps, folders and websites out of your time off"
  homepage "https://github.com/jamesdodd/boundary"
  url "file:///private/tmp/claude-501/-Users-jamesdodd/b1dca1f1-d6d2-4b58-b922-09484e519b53/scratchpad/boundary-0.1.0.tar.gz"
  sha256 "0ee886b0b41f6e2f3db4587556f1ba4ae38e24b259b2226af600557a2e05e5e9"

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
