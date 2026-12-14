class DoubleEspresso < Formula
  desc "Keeps your Mac awake with the lid closed, or only while AI agents work"
  homepage "https://github.com/antonitz/double-espresso"
  url "https://github.com/antonitz/double-espresso/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "dd9e673a5354420ba2f745ee4a96da398412ae991296a0f4bbd33aed84869e29"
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

      Upgrading from 1.1? Run double-espresso-setup again: 1.2 added a watchdog
      that turns sleep back on if the app stops running.

      New in 1.3: Codex support, phone alerts and timers. If you use agent mode,
      open the panel and click "Update..." to add the new hooks.

      New in 1.4: approve Codex prompts from your phone. Needs Tailscale on the
      Mac and phone, with HTTPS certificates enabled for your tailnet. Turn on
      "Approve from my phone" in the panel.

      To remove everything (sudoers rule, watchdog, Claude Code hooks):
        double-espresso-uninstall
    EOS
  end

  test do
    assert_predicate prefix/"Double Espresso.app/Contents/MacOS/DoubleEspresso", :executable?
    assert_predicate prefix/"Double Espresso.app/Contents/Resources/hook.sh", :exist?
  end
end
