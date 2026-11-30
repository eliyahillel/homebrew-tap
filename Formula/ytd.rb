class Ytd < Formula
  desc "Native macOS app for downloading YouTube video and audio (yt-dlp front end)"
  homepage "https://github.com/eliyahillel/YTD"
  url "https://github.com/eliyahillel/YTD/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "ccbffa023b37302df6446fce9182e298f0f304d69422639a69b84fc105424140"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "yt-dlp"

  def install
    system "./build.sh", "--dest", prefix
    (bin/"ytd").write <<~SH
      #!/bin/sh
      [ -n "$1" ] && printf %s "$1" | pbcopy
      exec open "#{opt_prefix}/YTD.app"
    SH
  end

  def caveats
    <<~EOS
      Open the app with:  ytd
      To also see it in your Applications folder, run once:
        ln -sf "#{opt_prefix}/YTD.app" ~/Applications/
    EOS
  end

  test do
    assert_path_exists prefix/"YTD.app/Contents/MacOS/YTD"
  end
end
