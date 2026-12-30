cask "poplaxy" do
  version "0.6.1"
  sha256 "7f1a22d2e5c18b18ee2b469bb5012e9ab380633806622749a1ffcb0b2465a492"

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
