cask "keycrumb" do
  version "0.3.1"
  sha256 "6ce997096ee93588879cc82edf34bd04673568a2fd025668f61efbcc0385c4de"

  url "https://downloads.keycrumb.com/v#{version}/KeyCrumb-#{version}.dmg"
  name "KeyCrumb"
  desc "Menu bar reference viewer for local cheat sheets"
  homepage "https://keycrumb.com/"

  livecheck do
    url "https://downloads.keycrumb.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "KeyCrumb.app"

  uninstall quit: "com.keycrumb.app"
end
