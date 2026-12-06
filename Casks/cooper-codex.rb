cask "cooper-codex" do
  version "2026.12.06,1056682"
  sha256 "18b69b5689c952e70e3a621efa3da39a9c2ca722e9e4369b03f8050dd9505ac3"

  url "https://renexra.ai/cooper/downloads/cooper-codex-macos-arm64-#{version.csv.second}.zip"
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
