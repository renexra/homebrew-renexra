cask "cooper-codex" do
  version "26b9d76"
  sha256 "2806856089ac972db3ebed65dcd51f91f1e1b7d9dec86571f4535e8e7745e7b7"

  url "https://renexra.ai/cooper/downloads/cooper-codex-macos-arm64-#{version}.zip"
  name "Cooper Codex"
  desc "Local daemon for Cooper coordination in Codex"
  homepage "https://renexra.ai/cooper/"

  depends_on :macos
  depends_on arch: :arm64

  binary "cooper-codex"

  caveats <<~EOS
    This is an Apple Silicon engineering preview. It is not Developer ID signed
    or notarized. Keep macOS security settings enabled.

    Installation places the CLI on PATH. Enroll a workspace from Renexra
    before starting the daemon. The Codex plugin is installed separately.
  EOS
end
