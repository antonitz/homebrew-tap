class DoubleEspresso < Formula
  desc "Menu bar toggle that keeps your Mac awake with the lid closed"
  homepage "https://github.com/antonitz/double-espresso"
  url "https://github.com/antonitz/double-espresso/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "00691148ed88a11d52b48b342304bcddc574a648a24644485779f8f016598993"
  license "MIT"

  depends_on :macos

  def install
    system "./build.sh"
    prefix.install "build/Double Espresso.app"
    libexec.install "setup.sh"
    (bin/"double-espresso-setup").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/setup.sh" "#{opt_prefix}/Double Espresso.app"
    EOS
  end

  def caveats
    <<~EOS
      Finish setup (asks for your password once to allow the one-click toggle):
        double-espresso-setup
    EOS
  end

  test do
    assert_predicate prefix/"Double Espresso.app/Contents/MacOS/DoubleEspresso", :executable?
  end
end
