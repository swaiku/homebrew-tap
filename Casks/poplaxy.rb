cask "poplaxy" do
  version "0.5.1"
  sha256 "d4cbd27f38a54e791e79a0b3263d947aca7f4aa37264eb07046ba7094d445672"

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
