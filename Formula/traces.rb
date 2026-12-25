class Traces < Formula
  desc "Read logs, deployments and traces from Vercel, Railway and Jaeger"
  homepage "https://github.com/fdarian/traces"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.2.0/traces-darwin-arm64.tar.gz"
      sha256 "de067ccdc9adc02ee0c0b507c9d1b5d3cf6f532f86f067b4ff3a4705464a823a"
    else
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.2.0/traces-darwin-x64.tar.gz"
      sha256 "6a31fb301eb328efcf4470d43d73043176dfa73f2e0a28bed5dd94876f0c0e81"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.2.0/traces-linux-arm64.tar.gz"
      sha256 "a8474cb91cdc62794cad79554f38b5154158f00720cd3f88b62874d1f5957630"
    else
      url "https://github.com/fdarian/traces/releases/download/%40traces%2Fcli%400.2.0/traces-linux-x64.tar.gz"
      sha256 "9a66e932d2be7d08194a8a739760665e553ae4b467d04d30b687a594fc3cc52c"
    end
  end

  def install
    bin.install "traces"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/traces --version")
  end
end
