# Renexra Homebrew tap

Install the Cooper daemon engineering preview on Apple Silicon:

```sh
brew install --cask renexra/renexra/cooper-codex
```

The cask points to the same checksum-pinned archive as the direct download on
[Renexra](https://renexra.ai/cooper/). The preview binary has an ad-hoc signature. It is neither Developer ID
signed nor notarized. The cask leaves macOS security settings in place.

Use **Connect Codex** in the selected Renexra workspace for enrollment and
plugin setup. The cask installs the executable only. Enrollment is explicit,
and the workspace profile lives outside Homebrew's install directory.
Private staging also requires a separate operator-issued Access credential.

When a newer version is available, stop the daemon, run
`brew upgrade --cask renexra/renexra/cooper-codex`, and restart the daemon
with the same workspace profile. The cask does not write or delete profiles
or Keychain entries.

## Release verification

Before advertising a signed pilot release, test two consecutive releases on an
independent clean Apple Silicon Mac with default Gatekeeper settings. Use the
same Developer ID team and executable identifier for both versions. Install
the first release through this tap, enroll once in the pilot workspace, record
the workspace and device ID, and verify hook-free delivery. Stop the daemon,
upgrade through the tap, restart with the same profile, and check that the
workspace and device ID are unchanged. Verify hook-free delivery again and
observe Keychain access across both a restart and the upgrade. Never include
credentials, Keychain exports, or enrolled profiles in release artifacts.
