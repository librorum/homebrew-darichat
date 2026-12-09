# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.8.6"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.6-darwin-arm64"
      sha256 "b278c036f6e99857526a45c3e08a354ce8f44920bd1657d8b52fc77428730230"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.6-darwin-amd64"
      sha256 "4b743219e84226e1b3c185c73387f6e9e611c8ed022a69ea3722df1f20436a2c"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.6-linux-arm64"
      sha256 "f8a080a8979d8b58b4af32dcc7927ca1e008e2d0fc4e51e8bfba8181b72a10c4"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.6-linux-amd64"
      sha256 "aa4bb56728f3daa4ef8e323271867fa0b047b9f68a32d1d54ad768f2d9cc82d1"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
