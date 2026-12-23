class Oagent < Formula
  desc "MCP server that exposes ACP-compatible coding agents"
  homepage "https://github.com/fdarian/oagent"
  version "0.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.6.0/oagent-darwin-arm64.tar.gz"
      sha256 "13d0faa50b331b61d53f1fb64669b2b693243fc7d3be48bc3612464699ad780f"
    else
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.6.0/oagent-darwin-x64.tar.gz"
      sha256 "30bb0f1546b30a5cd25df2c1a469a9fb026120952159e86ac3c4ede61141df02"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.6.0/oagent-linux-arm64.tar.gz"
      sha256 "00757180ad895d05bf7c180899a1181f75dfd76a3eb51070fbc6085484639c82"
    else
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.6.0/oagent-linux-x64.tar.gz"
      sha256 "e3842af8d6840859b853b800814235766da7c2f9609258cb5d212b96f2d34fa4"
    end
  end

  def install
    bin.install "oagent"
  end
end
