cask "ytd" do
  version "1.2.0"
  sha256 "9e3c22d22f9e61cc63bd437cea6bf70d3c83190ff5fcc6bc04c1f86a036dda93"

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
