class Traces < Formula
  desc "Read logs, deployments and traces from Vercel, Railway and Jaeger"
  homepage "https://github.com/fdarian/traces"
  version "0.1.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.1.3/traces-darwin-arm64.tar.gz"
      sha256 "fefd58117f716c34251c9accd01a8ac873132ed48e5fdd5e49d0d2e666dfa07d"
    else
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.1.3/traces-darwin-x64.tar.gz"
      sha256 "c1fd5535d3b5c5cecdb2e6cff37666d1fdb3bfb0386fab77393b4b4306cbc662"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.1.3/traces-linux-arm64.tar.gz"
      sha256 "18e0cfa43662b2e8e8f0fd4d9df70d8613ba9a4ef21bfdee0ef9486caeb1496d"
    else
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.1.3/traces-linux-x64.tar.gz"
      sha256 "72137a16929b63910dfb089cb31ec7fb17ee13d3bced899748128b53dd47ca2f"
    end
  end

  def install
    bin.install "traces"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/traces --version")
  end
end
