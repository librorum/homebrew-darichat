# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.7"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.7-darwin-arm64"
      sha256 "ec932877de55712e880c789d5ae81831f0ab6b3e14f5bccd8cc932ce2c844b3e"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.7-darwin-amd64"
      sha256 "36add3626cb048104d809346755b6a2a062eb20a926425c26db9789cb10119bc"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.7-linux-arm64"
      sha256 "cea638d18fe8693b7269a4295002f502f519f6746bc92a2297bcbe5727d8176a"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.7-linux-amd64"
      sha256 "52686aab2794cec4b8d9376d315645e1311e1cb55de2dc0d7004758dea907b01"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
