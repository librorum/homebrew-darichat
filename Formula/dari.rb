# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.6"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.6-darwin-arm64"
      sha256 "8ab0d156c46844f7319da96fd49e239d85892a9a9eb61be34aa2bf5f749b492b"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.6-darwin-amd64"
      sha256 "f92cf900310d8f698fdf562fe368169a06c5a494df6322e544ebd570d80596c6"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.6-linux-arm64"
      sha256 "37790d553e790cbcc3d7d8c18555a858aa1918878db52402e7383f93f226e5b8"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.6-linux-amd64"
      sha256 "23603fd28ddbc65a0a72ece18120e4f81283a99e8bc94ed2e73eeec6fdf4ae48"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
