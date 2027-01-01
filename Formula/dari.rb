# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.8"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.8-darwin-arm64"
      sha256 "4d519d464bf6c453c17d9e870c2c9e96f0a7d6cb040069da7acff04b67622ade"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.8-darwin-amd64"
      sha256 "22ddb35a8cfb1f164079c35041a26f046f3b86b63e02fce3ed0b8897d04a0464"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.8-linux-arm64"
      sha256 "adbadc8ff043fbd6735a7f8c19fc05029a23e0c1668d21e772398714b8d4c583"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.8-linux-amd64"
      sha256 "9a47f9ad332721ecc9edbcd0d772a7fc47df3f5e2b77f2673f6590265123219a"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
