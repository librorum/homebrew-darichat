# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.8.7"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.7-darwin-arm64"
      sha256 "7f51c765884bba8afb96432d3d3445c74ca7f8c935fca22fe56765397a028c7f"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.7-darwin-amd64"
      sha256 "256f3d8b8602ea65a3acacb9721d05f47c247f254b5ab9609be1e532cd58aab3"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.7-linux-arm64"
      sha256 "cc95d4a66cffecceaba122c342ba5c699fef43872be32882a0707cd902eb3900"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.7-linux-amd64"
      sha256 "bd0881c621bd6362b5fed9d257c2109cf2e4c2c1c26c4944d133c6463d03fa5e"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
