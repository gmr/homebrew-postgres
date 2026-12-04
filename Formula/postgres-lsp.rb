class PostgresLsp < Formula
  desc "Language Server Protocol implementation for PostgreSQL and PL/pgSQL"
  homepage "https://github.com/gmr/postgres-lsp"
  version "1.3.3"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.3/postgres-lsp-aarch64-apple-darwin.tar.gz"
      sha256 "8d9ce78095f7c29f0a9bc44a27ea16452f715eaa710d2608ca76d9adc8679c9c"
    end
    on_intel do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.3/postgres-lsp-x86_64-apple-darwin.tar.gz"
      sha256 "f042809a512d7093dea9e30667008fda58add10f237e4d60dd84444117bd8944"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.3/postgres-lsp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6726f259c91c39057c5e4b7f5e707c03bc626df4285e660ccd8db3ee8483bbe"
    end
    on_intel do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.3/postgres-lsp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df33fed1bf6f0e958114080c15a8982597a824a7bac86c43368e50763ded6ad3"
    end
  end

  def install
    bin.install "postgres-lsp"
  end

  test do
    assert_match "Language Server for PostgreSQL and PL/pgSQL", shell_output("#{bin}/postgres-lsp --help")
  end
end
