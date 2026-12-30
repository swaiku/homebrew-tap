cask "poplaxy" do
  version "0.7.0"
  sha256 "701d25f8d1fe8bb1c51c4df1f407c232bcc474f7196c961c7c06a1c47f6fc721"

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
