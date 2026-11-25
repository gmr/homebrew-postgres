class Pglifecycle < Formula
  desc "PostgreSQL schema management tool"
  homepage "https://github.com/gmr/pglifecycle"
  version "2.0.0-beta.5"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.5/pglifecycle-aarch64-apple-darwin.tar.gz"
      sha256 "eda4c690f8093210287a0b85fa5295c108023a59427af0213fc379d855a06a98"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.5/pglifecycle-x86_64-apple-darwin.tar.gz"
      sha256 "0e2b98a28246d3eb351c8efd009e4fad0dd0aca2b468665009babbc231e375d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.5/pglifecycle-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46bd62b7fb6999515db46398fc5f6b781d56d43768e90ce85eac2dbb349fe322"
    end
    on_intel do
      url "https://github.com/gmr/pglifecycle/releases/download/2.0.0-beta.5/pglifecycle-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05c34eb5c82a638fd9af74957881337bf38057a7359bd51ba4229e0824beb051"
    end
  end

  def install
    bin.install "pglifecycle"
  end

  test do
    assert_match "PostgreSQL Schema Management", shell_output("#{bin}/pglifecycle --help")
  end
end
