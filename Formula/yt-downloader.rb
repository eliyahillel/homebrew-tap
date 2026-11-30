class YtDownloader < Formula
  desc "Native macOS app for downloading YouTube video and audio (yt-dlp front end)"
  homepage "https://github.com/eliyahillel/YTD"
  url "https://github.com/eliyahillel/YTD/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ac5db2babeb8ccc248acb62b12c2076170ded87e6e55e11d2af0d527ed72b3ab"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "yt-dlp"

  def install
    system "./build.sh", "--dest", prefix
    (bin/"yt-downloader").write <<~SH
      #!/bin/sh
      [ -n "$1" ] && printf %s "$1" | pbcopy
      exec open "#{opt_prefix}/YT Downloader.app"
    SH
  end

  def caveats
    <<~EOS
      Open the app with:  yt-downloader
      To also see it in your Applications folder, run once:
        ln -sf "#{opt_prefix}/YT Downloader.app" ~/Applications/
    EOS
  end

  test do
    assert_path_exists prefix/"YT Downloader.app/Contents/MacOS/YTDownloader"
  end
end
