class Oagent < Formula
  desc "MCP server that exposes ACP-compatible coding agents"
  homepage "https://github.com/fdarian/oagent"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.5.0/oagent-darwin-arm64.tar.gz"
      sha256 "c5181b44aa97645bfaf87328d7167272ea57b2cbcd055746231f671c997fb950"
    else
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.5.0/oagent-darwin-x64.tar.gz"
      sha256 "6d901b29c6ce659e8cc05cbb1837ef43e7763ec13690348d87212ffa918f4e57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.5.0/oagent-linux-arm64.tar.gz"
      sha256 "9ce5841917854ccd4c733bcad9af5208ffd9894ce7a7c97daa19a87168879bc9"
    else
      url "https://github.com/fdarian/oagent/releases/download/oagent%400.5.0/oagent-linux-x64.tar.gz"
      sha256 "b90e4faa342a036e52bf2f8e50b6a73ca2f1f27c26a05c9d8e346ba6a2f61d5e"
    end
  end

  def install
    bin.install "oagent"
  end
end
