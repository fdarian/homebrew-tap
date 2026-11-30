class Devsess < Formula
  desc "Run named groups of dev services from a background daemon"
  homepage "https://devsess.fdarian.com"
  version "0.2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.0/devsess-darwin-arm64.tar.gz"
    sha256 "dae5825bb8fe89636d7b3e9bf3b01c19406430a1ce090c7121cd0ee4adbc4223"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.0/devsess-linux-arm64.tar.gz"
      sha256 "64054560289746e6a2c516e65c023e9cc3dde97f04a77a4ad9586a82dc41fc92"
    else
      url "https://github.com/fdarian/devsess/releases/download/%40devsess%2Fcli%400.2.0/devsess-linux-x64.tar.gz"
      sha256 "6475a72070f2fe3a96b03e503d571637b694132e3eb8605aa854f5147193c7fd"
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
