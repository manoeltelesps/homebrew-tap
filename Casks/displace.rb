cask "displace" do
  version "1.0.2"
  sha256 "7f234df723f159d163c1bd3e9ce934ff4d230d0e9aeea0049b1a8dbd3bd16e20"

  url "https://github.com/manoeltelesps/displace/releases/download/v#{version}/Displace.zip"
  name "Displace"
  desc "Arrange your MacBook next to an external display in one click"
  homepage "https://github.com/manoeltelesps/displace"

  depends_on macos: ">= :ventura"

  app "Displace.app"

  # Not notarized yet: remove the quarantine flag so macOS opens it
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Displace.app"]
  end

  uninstall quit: "com.manoeltelesps.displace"

  zap trash: "~/Library/Preferences/com.manoeltelesps.displace.plist"
end
