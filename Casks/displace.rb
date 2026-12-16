cask "displace" do
  version "1.0.0"
  sha256 "6a2d5570491358e714a596fff1b5adbdf3bd4b5ce1a4f16c6f1c666940945728"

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
