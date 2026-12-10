# 다리챗 저장소의 `pnpm run release:cli` 가 version·url·sha256 을 갱신한다. 손으로 고치지 마라.
class Dari < Formula
  desc "CLI for DariChat and DariWiki"
  homepage "https://darichat.com/"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.0-darwin-arm64"
      sha256 "876b0e7fb23b1d41a22739ad1683aa17237c3c915a799a1e21165ff256905e22"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.0-darwin-amd64"
      sha256 "ad957c1909f30dc17b98e5f49705acec1f8a684ef626d577b3565bcaa76ca530"
    end
  end

  on_linux do
    on_arm do
      url "https://darichat.com/api/file/download/dari-0.9.0-linux-arm64"
      sha256 "8da5e550f85fb14d556adfceccf5e267c49c3d808902af59467f66eff3208aa0"
    end
    on_intel do
      url "https://darichat.com/api/file/download/dari-0.9.0-linux-amd64"
      sha256 "4c9243a0d9fb3842fd278504c6c95d281c7408acbb9399f2b84aafa014c3c41d"
    end
  end

  def install
    bin.install Dir["dari-*"].first => "dari"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dari version")
  end
end
