class Goldbar < Formula
  desc "Real-time gold price in macOS menu bar (RMB/g)"
  homepage "https://github.com/JSYRD/GoldBar"
  url "https://github.com/JSYRD/GoldBar/releases/download/v0.0.1/GoldBar-0.0.1.dmg"
  sha256 "b0484d35b42d07610bab0dc62f7c12344b325e73efefb3e1ec39492fc6647d99"
  version "0.0.1"
  license "MIT"

  depends_on macos: :ventura

  def install
    prefix.install "GoldBar.app"
  end

  def caveats
    <<~EOS
      GoldBar.app was installed to:
        #{prefix}/GoldBar.app

      To start GoldBar, open it from Applications or run:
        open #{prefix}/GoldBar.app
    EOS
  end

  test do
    system "test", "-d", "\#{prefix}/GoldBar.app"
  end
end
