class PostgresLsp < Formula
  desc "Language Server Protocol implementation for PostgreSQL and PL/pgSQL"
  homepage "https://github.com/gmr/postgres-lsp"
  version "1.3.4"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.4/postgres-lsp-aarch64-apple-darwin.tar.gz"
      sha256 "8189deaa35ffc3d7346406601686a4da77d3a92b148a2685f6bde14472fc4930"
    end
    on_intel do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.4/postgres-lsp-x86_64-apple-darwin.tar.gz"
      sha256 "eb82a0f0a9fd75fee34f7fc26d445eaeb03027366ce7a8e27c3485b6d5f73b6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.4/postgres-lsp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07c3b976ca21e61b7d5f7970538b6bb92a35874318be3f8c9e4ebd67d0f1d8b4"
    end
    on_intel do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.4/postgres-lsp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f047e47a4aac14d859288bba73cc6036c2e20020ee84848c8c70835f1812dcb"
    end
  end

  def install
    bin.install "postgres-lsp"
  end

  test do
    assert_match "Language Server for PostgreSQL and PL/pgSQL", shell_output("#{bin}/postgres-lsp --help")
  end
end
