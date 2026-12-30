# Homebrew formula for ace (https://github.com/jhayonline/ace).
class Ace < Formula
  desc "Package manager for the Xenith language"
  homepage "https://github.com/jhayonline/ace"
  url "https://github.com/jhayonline/ace/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "86f48727c3cbb2e9f94c71377ac3ba9fb606219325df2b599818e555ca1f5b1d"
  license "MIT"
  head "https://github.com/jhayonline/ace.git", branch: "main"

  depends_on "jhayonline/xenith/xenith"

  # The one package that ace needs. An ace can't fetch it before there is an ace.
  resource "toml" do
    url "https://github.com/jhayonline/toml/archive/refs/tags/v0.1.1.tar.gz"
    sha256 "940e32a87beab65b8bc1c69743c02d3115c200faa69ecc724926d365a0284476"
  end

  def install
    resource("toml").stage buildpath/".ace/packages/toml"
    system "xenith", "build"
    bin.install "target/host/debug/#{buildpath.basename}" => "ace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ace --version") unless build.head?
    system bin/"ace", "new", "hello"
    cd "hello" do
      system bin/"ace", "build"
    end
  end
end
