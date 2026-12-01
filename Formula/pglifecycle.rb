class Pglifecycle < Formula
  desc "PostgreSQL schema management tool"
  homepage "https://github.com/gmr/pglifecycle"
  version "2.0.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0/pglifecycle-aarch64-apple-darwin.tar.gz"
      sha256 "2689763def639e554924ba0eacd3395bfc22de6e6b4849f1d892d0b4dc987109"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0/pglifecycle-x86_64-apple-darwin.tar.gz"
      sha256 "330d235bf21eeafe6c24b15640e3cc1449f72bd597deb72f3e9920760013ade6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0/pglifecycle-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ac5390b0500a8d15ce02ecf89e16c9408888986fc3aed7e5254c7f433855f81"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0/pglifecycle-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab3ed712c0b4f40092490c77669f6259fc9d5d6401a9898e6d785b597cc52a49"
    end
  end

  def install
    bin.install "pglifecycle"
  end

  test do
    assert_match "PostgreSQL Schema Management", shell_output("#{bin}/pglifecycle --help")
  end
end
