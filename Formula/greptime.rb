class Greptime < Formula
  desc "An open-source, cloud-native, distributed time-series database with PromQL/SQL/Python supported."
  homepage "https://github.com/GreptimeTeam/greptimedb"
  version "v1.3.2"
  license "Apache-2.0"

  if Hardware::CPU.intel?
    url "https://github.com/GreptimeTeam/greptimedb/releases/download/v1.3.2/greptime-darwin-amd64-v1.3.2.tar.gz"
    sha256 "2ac69d2ede73a4cd71994aec976a1a42871b20c89885d6bf8a532eada57b3519"
  elsif Hardware::CPU.arm?
    url "https://github.com/GreptimeTeam/greptimedb/releases/download/v1.3.2/greptime-darwin-arm64-v1.3.2.tar.gz"
    sha256 "9bfb313676b49104c7598b7bc64ecc06cfd58d0fea8dbb72a3f22df784848214"
  end

  def install
    bin.install "greptime"
  end

  service do
    run [opt_bin/"greptime", "standalone", "start"]
    keep_alive true
    working_dir HOMEBREW_PREFIX
    log_path var/"log/greptimedb/greptime_output.log"
    error_log_path var/"log/greptimedb/greptime_output.log"
  end
end
