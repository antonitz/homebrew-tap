class DoubleEspresso < Formula
  desc "Keeps your Mac awake with the lid closed, or only while Claude Code works"
  homepage "https://github.com/antonitz/double-espresso"
  url "https://github.com/antonitz/double-espresso/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "4c5a8409c2119c9d2ff92c6c88dac8ab64ace4b9b9bc1174f2a864d3edaef865"
  license "MIT"

  depends_on :macos

  def install
    system "./build.sh"
    prefix.install "build/Double Espresso.app"
    libexec.install "setup.sh", "uninstall.sh"
    (bin/"double-espresso-setup").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/setup.sh" "#{opt_prefix}/Double Espresso.app"
    EOS
    (bin/"double-espresso-uninstall").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/uninstall.sh"
    EOS
  end

  def caveats
    <<~EOS
      Finish setup (asks for your password once to allow the one-click toggle):
        double-espresso-setup

      Upgrading from 1.1? Run double-espresso-setup again: 1.2 adds a watchdog
      that turns sleep back on if the app stops running.

      To remove everything (sudoers rule, watchdog, Claude Code hooks):
        double-espresso-uninstall
    EOS
  end

  test do
    assert_predicate prefix/"Double Espresso.app/Contents/MacOS/DoubleEspresso", :executable?
    assert_predicate prefix/"Double Espresso.app/Contents/Resources/hook.sh", :exist?
  end
end
