# Homebrew Taps

![from macOS 15](https://img.shields.io/badge/macOS-15.0+-blue.svg) <br>

A Homebrew tap containing custom casks (macOS apps) and formulae (CLI tools).

## Installation

### Homebrew (macOS)
```bash
brew tap foxfollow/stone
brew trust --tap foxfollow/stone

# Cask — Stone Clipboarder Tool (.app)
brew install stone-clipboarder-tool

# Cask — StoneVPN Manager (.app, macOS 26+)
brew install --cask stone-vpn-manager

# Formula — remote-launcher (CLI)
brew install remote-launcher
```

The app will be automatically configured to run without security warnings.

### StoneVPN Manager

Menu bar app for WireGuard, OpenVPN, Defguard and Cisco Secure Client tunnels,
with a DNS doctor, split DNS and route/network diagnostics. Requires macOS 26 Tahoe.
Root actions go through a privileged helper — install it in
*Settings → Helper* and approve it in *System Settings → General → Login Items*.
Backends are not bundled: `brew install wireguard-tools openvpn` as needed.
Updates itself via Sparkle.

### remote-launcher

Run Claude Code on your Mac while executing every Bash command on a remote
Linux host via SSH. After install, check your setup:

```bash
remote-launcher-doctor            # file/PATH checks
remote-launcher-doctor <ssh-host> # also test a live SSH round-trip
```

`remote-launcher` drives the [Claude Code](https://docs.claude.com/en/docs/claude-code)
CLI (`claude`), which is not available via Homebrew — install it separately.

### Manual Download
Download the latest `.zip` from Releases:
[Stone Clipboarder Tool](https://github.com/foxfollow/Stone-Clipboarder-Tool/releases) ·
[StoneVPN Manager](https://github.com/foxfollow/stone-vpn-managment/releases)

If macOS blocks the app on first launch:
```bash
xattr -d com.apple.quarantine /Applications/StoneClipboarderTool.app
xattr -d com.apple.quarantine /Applications/StoneVPNManager.app
```


## More Information

- [Stone Clipboarder Tool on GitHub](https://github.com/foxfollow/Stone-Clipboarder-Tool)
- [StoneVPN Manager on GitHub](https://github.com/foxfollow/stone-vpn-managment) · [website](https://foxfollow.github.io/stone-vpn-managment/)
- [remote-launcher on GitHub](https://github.com/foxfollow/remote-launcher)
