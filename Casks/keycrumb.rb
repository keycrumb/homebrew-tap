cask "keycrumb" do
  version "0.4.0"
  sha256 "ca88a84293a731774ed20912f63ea61044cf5b86d73ecdc468100a8dd012fea5"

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
