cask "cooper-codex" do
  version "2026.12.06,7c871ec"
  sha256 "087b95a8b78044d04c7231903e6c1c821bbeffa59b3dcfd410cbda0b070feb87"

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
