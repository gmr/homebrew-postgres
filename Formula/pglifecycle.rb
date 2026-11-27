class Pglifecycle < Formula
  desc "PostgreSQL schema management tool"
  homepage "https://github.com/gmr/pglifecycle"
  version "2.0.0-beta.6"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.6/pglifecycle-aarch64-apple-darwin.tar.gz"
      sha256 "1c7f34997e4fad8c9bfc2be0d0247854d3730ff0deaeb8c1a385d5e44ac602bc"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.6/pglifecycle-x86_64-apple-darwin.tar.gz"
      sha256 "a74609f203590f0d589d5fbf202a1fb7111bc277a87205b2e764b52c45756aab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.6/pglifecycle-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b4d15e6cdb5e82e1f52ccffe548cf21be54b388d251092554f630cf45a53851"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.6/pglifecycle-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e40fddf78caa96066ec24f105288ada4be8f3e5e53d5d8bd44d265910d74652"
    end
  end

  def install
    bin.install "pglifecycle"
  end

  test do
    assert_match "PostgreSQL Schema Management", shell_output("#{bin}/pglifecycle --help")
  end
end
