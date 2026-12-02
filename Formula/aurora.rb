class Aurora < Formula
  # Written by helper.sh on every release: the version and sha256 are those of
  # the archive it attached to that release. Edit this file in the app's repo,
  # never in the tap.
  desc "Command for Aurora Glass: lets coding agents and scripts set the menu bar aurora"
  homepage "https://auroraglass.app/helper.html"
  url "https://github.com/gourneau/aurora-glass/releases/download/v0.1.189/aurora-macos-0.1.189.zip"
  version "0.1.189"
  sha256 "28f61d2fa6b46ca9197b5fde890f9318eb258a2335904e27d3be5fc0e79baf0a"

  # The same binary that ships inside the direct download of Aurora Glass:
  # signed with Developer ID and covered by that build's notarization.
  # `swift build` produces host-arch only, so this is an Apple silicon build.
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "aurora"
  end

  def caveats
    <<~EOS
      This is the helper for the App Store version of Aurora Glass. If you
      installed Aurora Glass from auroraglass.app or with the aurora-glass
      cask, you already have this command and do not need the formula.

      Connect your agents (each line adds a hook to that agent's own settings):

        aurora hooks --install            # Claude Code
        aurora hooks --install --codex    # Codex
        aurora hooks --install --cursor   # Cursor
        aurora hooks --install --grok     # Grok

      Then, in Aurora Glass: Settings > Agents > Allow Access.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aurora --version")
  end
end
