class Devsess < Formula
  desc "Run named groups of dev services from a background daemon"
  homepage "https://devsess.fdarian.com"
  version "0.2.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.1/devsess-darwin-arm64.tar.gz"
    sha256 "5d4773b9bf649891dd7bb524694450a25fc3e2276141d21ce840489ea1476f8b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.1/devsess-linux-arm64.tar.gz"
      sha256 "7eb1d1159a16cea23c205e66004b24cf25de2a07612903f996d27bcc7caec075"
    else
      url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.1/devsess-linux-x64.tar.gz"
      sha256 "51d7dd81f28df37f91a60814c06e62be96946ed6301e95f0ac6015999335984c"
    end
  end

  def install
    bin.install "devsess"
  end

  def caveats
    <<~EOS
      After upgrading, run `devsess daemon restart` so the background daemon
      (and on macOS its launchd job) uses the new binary.
    EOS
  end
end
