cask "poplaxy" do
  version "0.4.0"
  sha256 "a769ba1bfb5c58e727e119c9c73f579ec46cb5083597d03ac2627486302c4bd4"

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
