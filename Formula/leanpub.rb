# Written by bin/mobile-release in Leanpub's repository; don't edit by hand.
class Leanpub < Formula
  desc "Work with your Leanpub books from the command line"
  homepage "https://leanpub.com/help/cli"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://leanpub.com/downloads/cli/v0.1.4/leanpub-aarch64-apple-darwin.tar.gz"
      sha256 "3611f599a08e6710bf4dc1ec67a89c5a7a920dabaf6b924c6d994a09a405ae55"
    end
    on_intel do
      url "https://leanpub.com/downloads/cli/v0.1.4/leanpub-x86_64-apple-darwin.tar.gz"
      sha256 "90339ef35c6d53b2fa9d121e0de6ea22fa0d544f4fd571c57fbf06ff1ac74b9d"
    end
  end

  on_linux do
    on_arm do
      url "https://leanpub.com/downloads/cli/v0.1.4/leanpub-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44cd1879cc8a0d685057e33d8bd578a45358f2e9461491a5a581b10d3542d4fb"
    end
    on_intel do
      url "https://leanpub.com/downloads/cli/v0.1.4/leanpub-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a02366f749bb84dddb796fa88da5832f3bed8fd88a1d33288f92bb024a80cf7"
    end
  end

  def install
    bin.install "leanpub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leanpub --version")
  end
end
