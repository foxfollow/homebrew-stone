cask "stone-vpn-manager" do
  version "0.2.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/foxfollow/stone-vpn-managment/releases/download/v#{version}/StoneVPNManager.zip"
  name "StoneVPN Manager"
  desc "Menu bar manager for WireGuard, OpenVPN, Defguard and Cisco VPN tunnels"
  homepage "https://foxfollow.github.io/stone-vpn-managment/"

  livecheck do
    url "https://foxfollow.github.io/stone-vpn-managment/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # Sparkle updates the app in place; `brew upgrade` skips it unless --greedy.
  auto_updates true
  depends_on macos: :tahoe

  app "StoneVPNManager.app"

  # Ad-hoc signed (no Apple Developer ID): drop the quarantine flag so the
  # first launch isn't blocked by Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/StoneVPNManager.app"],
        must_succeed: false
  end

  uninstall launchctl: "com.foxfollow.stonevpnmanager.helper",
            quit:      "com.foxfollow.stonevpnmanager"

  zap trash: [
    "~/Library/Application Support/StoneVPNManager",
    "~/Library/Caches/com.foxfollow.stonevpnmanager",
    "~/Library/HTTPStorages/com.foxfollow.stonevpnmanager",
    "~/Library/Preferences/com.foxfollow.stonevpnmanager.plist",
  ]

  caveats <<~EOS
    Root actions (wg-quick, openvpn, DNS, routes) go through a privileged helper:
      StoneVPN Manager → Settings → Helper → Install, then approve it in
      System Settings → General → Login Items.
    Without it, each such action asks for the administrator password once.

    Backends are not bundled — install what you use, e.g.:
      brew install wireguard-tools openvpn
  EOS
end
