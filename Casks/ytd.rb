cask "ytd" do
  version "1.2.1"
  sha256 "838fd6f60bef7c52b43297b42ea2dbc29f75da80738023c20542fb8fd50efb0a"

  url "https://github.com/eliyahillel/YTD/releases/download/v#{version}/YTD-#{version}.zip"
  name "YTD"
  desc "Simple YouTube downloader built on yt-dlp and ffmpeg"
  homepage "https://github.com/eliyahillel/YTD"

  depends_on arch: :arm64
  depends_on formula: ["deno", "ffmpeg", "yt-dlp"]
  depends_on macos: :sonoma

  app "YTD.app"

  zap trash: [
    "~/Library/Application Support/YTD",
    "~/Library/Preferences/local.ytdownloader.plist",
  ]

  caveats <<~EOS
    YTD is not signed by Apple, so the first time you open it macOS will block it.
    To allow it: System Settings → Privacy & Security → scroll down → "Open Anyway" next to YTD.
  EOS
end
