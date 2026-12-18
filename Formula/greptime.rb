class Greptime < Formula
  desc "An open-source, cloud-native, distributed time-series database with PromQL/SQL/Python supported."
  homepage "https://github.com/GreptimeTeam/greptimedb"
  version "v1.3.3"
  license "Apache-2.0"

  if Hardware::CPU.intel?
    url "https://github.com/GreptimeTeam/greptimedb/releases/download/v1.3.3/greptime-darwin-amd64-v1.3.3.tar.gz"
    sha256 "84a949a2c4bc370d147f3ea0c0513af07475e97fb3948b69eb199456c54f4aae"
  elsif Hardware::CPU.arm?
    url "https://github.com/GreptimeTeam/greptimedb/releases/download/v1.3.3/greptime-darwin-arm64-v1.3.3.tar.gz"
    sha256 "09fdc3ba3c013bf6724bc7da16a6434f6ea5de06ce7bd792532dd9e465db796c"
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
