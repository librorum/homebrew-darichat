# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.5"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.5-darwin-arm64"
      sha256 "7bcfab9fb335864ccc7535b42ac4ac68a20e01a0f0565658897cd568fa8df6bd"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.5-darwin-amd64"
      sha256 "6e65467a3bea7e575b3c1376a6d241ee37c7196e20b7a2d6e395c30f5ff8af48"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.5-linux-arm64"
      sha256 "61896fcfe1d219c0101a97369574772ed847d813d6f68862d6ae9e7b4ed3e6a5"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.5-linux-amd64"
      sha256 "e4f3154d85d3df3d9bb4bb617f83a856b48f20f84c9d9504fd8eaa7f135748f0"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
