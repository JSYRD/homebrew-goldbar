class Goldbar < Formula
  desc "Real-time gold price in macOS menu bar (RMB/g)"
  homepage "https://github.com/JSYRD/GoldBar"
  url "https://github.com/JSYRD/GoldBar/releases/download/v0.0.2/GoldBar-0.0.2.dmg"
  sha256 "791f091a88b0db2944f5d634e82a8e7a7e340efb1ef79c4f95eef3283354e0b4"
  version "0.0.2"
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
