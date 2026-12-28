# Homebrew formula for ace (https://github.com/jhayonline/ace).
class Ace < Formula
  desc "Package manager for the Xenith language"
  homepage "https://github.com/jhayonline/ace"
  url "https://github.com/jhayonline/ace/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "db7d0e7d8bc724595493e84107739f2a7196c31e9a59b4174debcd43b8c3cf51"
  license "MIT"
  head "https://github.com/jhayonline/ace.git", branch: "main"

  depends_on "jhayonline/xenith/xenith"

  # The one package that ace needs. An ace can't fetch it before there is an ace.
  resource "toml" do
    url "https://github.com/jhayonline/toml/archive/refs/tags/v0.1.0.tar.gz"
    sha256 "421eab63e55e7904ad84ecaea08f88d18f82c714c02c3dfc48b30c885f998061"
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
