cask "keycrumb" do
  version "0.3.0"
  sha256 "da7310cb53c178b71d01e8f0cdf05e6f5274286e2636ea262ffefc0da0e32589"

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
