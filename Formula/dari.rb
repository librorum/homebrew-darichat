# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.4"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.4-darwin-arm64"
      sha256 "e11045a99455e6dc5fa28a1382c2063bcbff83ad9c285bfcedd5e6aee2be5c86"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.4-darwin-amd64"
      sha256 "b10c57135796760e77f754138a9615e174cd120ef0151aa81d187ac0f7c9e4d9"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.4-linux-arm64"
      sha256 "48b8b0fcf256ad17c059c46632150923e344c8e2ce62422557024eb7eadc0cf9"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.4-linux-amd64"
      sha256 "9c255c1acfd6d39f4be732a516413d8db13a270dc901d9c374fa3795df619717"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
