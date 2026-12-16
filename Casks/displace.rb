cask "displace" do
  version "1.1.0"
  sha256 "c3cfeb85954b7f782994dade94cebc65dd46604cb8be0dbae5d15902fbd9616d"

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
