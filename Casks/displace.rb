cask "displace" do
  version "1.0.1"
  sha256 "b37c5e4750c295175d3c727266ce4857a67c66737223e6e5d7883c58c71dda50"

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
