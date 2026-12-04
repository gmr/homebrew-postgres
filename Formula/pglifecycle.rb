class Pglifecycle < Formula
  desc "PostgreSQL schema management tool"
  homepage "https://github.com/gmr/pglifecycle"
  version "2.0.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.1/pglifecycle-aarch64-apple-darwin.tar.gz"
      sha256 "9a6b9c2aebe8bb5512b6433bf64adfd63cc29646faef4331f720e3f022a739fe"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.1/pglifecycle-x86_64-apple-darwin.tar.gz"
      sha256 "82685c57b76394c2d7f2c5b8f4d30f458b32866b2b3d95567b7d19690f169026"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.1/pglifecycle-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "914810093d94ce7849a9227cee88be7552b3ead3cd83263ecea3a0448b46bea5"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.1/pglifecycle-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0832901af99e52d41b3ac36764bbbba4b8627780db40ec622e0863eac399458"
    end
  end

  def install
    bin.install "pglifecycle"
  end

  test do
    assert_match "PostgreSQL Schema Management", shell_output("#{bin}/pglifecycle --help")
  end
end
