class Devsess < Formula
  desc "Run named groups of dev services from a background daemon"
  homepage "https://devsess.fdarian.com"
  version "0.2.2"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.2/devsess-darwin-arm64.tar.gz"
    sha256 "95c2820b5f7dfad614e343d116454396bc5d2c92ef8bca87dfa6c8d58dcacc54"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.2/devsess-linux-arm64.tar.gz"
      sha256 "e6ccd4b953a2ab40770e23607fb00cd8a43c56054768ea34872236f1aa6e54a3"
    else
      url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.2/devsess-linux-x64.tar.gz"
      sha256 "474f897c3fdbb735395f26785c439d6125c38af187bca3df13494e6877882a12"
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
