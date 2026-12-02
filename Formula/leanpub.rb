# Written by bin/mobile-release in Leanpub's repository; don't edit by hand.
class Leanpub < Formula
  desc "Work with your Leanpub books from the command line"
  homepage "https://leanpub.com/help/cli"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://leanpub.com/downloads/cli/v0.1.3/leanpub-aarch64-apple-darwin.tar.gz"
      sha256 "c40e2c770c19f8def3fcf83ad62098bb1d8a7ca0c526c7ac7a0a017d615af0bb"
    end
    on_intel do
      url "https://leanpub.com/downloads/cli/v0.1.3/leanpub-x86_64-apple-darwin.tar.gz"
      sha256 "ceb533222690db7e6a3bacbfa2e0df472c4a2396e05c40c750c4704137364b07"
    end
  end

  on_linux do
    on_arm do
      url "https://leanpub.com/downloads/cli/v0.1.3/leanpub-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5380ad70a73b6759f4858bcb9ed0c8bb9dfff8cf77e57686ce9906a98ff58f84"
    end
    on_intel do
      url "https://leanpub.com/downloads/cli/v0.1.3/leanpub-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a1d9d053849b4f9a6fdb29d61381a70da47e8ddef4a080681ce8de426321a67b"
    end
  end

  def install
    bin.install "leanpub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leanpub --version")
  end
end
