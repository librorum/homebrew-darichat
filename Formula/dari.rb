# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.8.4"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.4-darwin-arm64"
      sha256 "03a9ad861d5febede7b0be03253705562dfd7453c2227fd7a6da13915c1587c6"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.4-darwin-amd64"
      sha256 "246b50b4505af26cd78021a83e4abe889cbb52b78b12b7c860d07af7005aca87"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.4-linux-arm64"
      sha256 "02087f632abb62bd8a875165ed875d7e61000e6c451360ab8f34fedc25e48f7b"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.4-linux-amd64"
      sha256 "f803b4230afbbbd401683317c333b6bb6fbdadfb0ae7b52c83d6311bb6232eaf"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
