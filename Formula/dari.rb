# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.2"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.2-darwin-arm64"
      sha256 "0e08e3ddc79f4051e23053efb5e97af253d9e67c336d4bef03df17b634932dac"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.2-darwin-amd64"
      sha256 "e735e86a0145bd8ccfb846d0f3c30cb33499633561d1c74fc245e7c5e3dc444c"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.2-linux-arm64"
      sha256 "55fcbe416e53d5902f63e301aca3ff60851fa0c3a8b2c7328c5c9b9e83ae6897"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.2-linux-amd64"
      sha256 "397002e9d35fcb4ca8090936a42f9cfd40cb8fcf895e74cb94b9698aeecdca86"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
