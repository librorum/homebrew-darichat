# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.8.8"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.8-darwin-arm64"
      sha256 "90736a570236a5326b7c908042c06e4a609e112a91fa725767b69692087deec6"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.8-darwin-amd64"
      sha256 "3b29188796ad5b78dcb9d68b6c2b0303ab23acb002fb1bc73585293c69c73448"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.8-linux-arm64"
      sha256 "ff4161433d4a8807eca1eff882e13c86bd540b32bf4716fb6435503c6b3206e4"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.8-linux-amd64"
      sha256 "5b45ef095d5ef35e8616e580f971992f9d11dff0f97b61bad81d3644199b389b"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
