# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.1"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.1-darwin-arm64"
      sha256 "52b7dad99abf5a804db6fb7eed9f1b431cf3df1c71b7cee3c093307b452c918e"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.1-darwin-amd64"
      sha256 "7096536e1cd463419345b12d4bbf88a77111c9633d690ed69864509d423c71ce"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.1-linux-arm64"
      sha256 "39375b0db47f5e04b5dc2467d987c4adf20de9d53851291b435a8fccaab16424"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.1-linux-amd64"
      sha256 "76b007ff21b0e7adfe7651a69187d6913be510b6251d13aa3e3f8eac4d4b8fec"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
