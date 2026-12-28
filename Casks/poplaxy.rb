cask "poplaxy" do
  version "0.5.0"
  sha256 "270b14de2aeb5d56cc777c0cb3bc5df13a9c72195fef453f1a449c077e2066ed"

  url "https://github.com/swaiku/poplaxy/releases/download/v#{version}/Poplaxy-x86_64.AppImage"
  name "Poplaxy"
  desc "Movie and series player"
  homepage "https://github.com/swaiku/poplaxy"

  depends_on arch: :x86_64
  depends_on :linux

  app_image "Poplaxy-x86_64.AppImage", target: "Poplaxy.AppImage"

  zap trash: [
    "~/.cache/poplaxy",
    "~/.local/share/poplaxy",
  ]
end
