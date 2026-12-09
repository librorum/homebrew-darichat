# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.8.9"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.9-darwin-arm64"
      sha256 "91ba4a966e950d51e61ae7cb96a55f410c4645c2ec25c1ac79f3e202a01f1141"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.9-darwin-amd64"
      sha256 "1f2f0fa9ff0c36892e9745fa9ad5fff339c0548291b1eb52bc5736624a98744e"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.8.9-linux-arm64"
      sha256 "e3bb0eaedafed46564cbe3ec972116a2be910a78305d820e253b9a775f739bd7"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.8.9-linux-amd64"
      sha256 "06afae3b8632e9991b13983b0e941ac39c4d1f71a4b94eb2b405bc878e18df3b"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
