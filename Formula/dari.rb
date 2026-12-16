# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.3"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.3-darwin-arm64"
      sha256 "978df9dbc54e7980d379a974806af2f73374445846316fc97fbfe1d43b04463a"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.3-darwin-amd64"
      sha256 "6d599729bf10284558de72b23807790b08a8dcee8c79240846b9d689754eaf59"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.3-linux-arm64"
      sha256 "7b07d57cc43a4fba48ee6510d35a8cc511b40d518b2b4d13c20b4b2fcc72229c"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.3-linux-amd64"
      sha256 "d56812b81c7552add2e51c2616dc7028becf07f6728bf6051c0bfefee6cbdff8"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
