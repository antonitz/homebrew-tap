class DoubleEspresso < Formula
  desc "Menu bar toggle that keeps your Mac awake with the lid closed"
  homepage "https://github.com/antonitz/double-espresso"
  url "https://github.com/antonitz/double-espresso/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "61a81d46d9c8709eb216235e3ed8fceea3e0b09cd4989f944cbd68623cb97cc8"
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
