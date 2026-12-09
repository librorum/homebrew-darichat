# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.8.5"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.5-darwin-arm64"
      sha256 "bdaf57a13cdd1831dbe46041dbbeb1c62393d7e6adf2effb3c2a196f6e66d96f"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.5-darwin-amd64"
      sha256 "679c3382d25dfd1ef13dce5af7d1cbbae7d48fa0d0e43085126ec18d13d13820"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.5-linux-arm64"
      sha256 "a84bcfbba3dae846c6980000a0d35a6ccb1c02fb6af059f06792dd3f1134c3dc"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.5-linux-amd64"
      sha256 "067a8bf9ae4689cffb65ca593884c6dfe936241b1db9a701e4ece40d5fc69953"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
