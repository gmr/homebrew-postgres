class PostgresLsp < Formula
  desc "Language Server Protocol implementation for PostgreSQL and PL/pgSQL"
  homepage "https://github.com/gmr/postgres-lsp"
  version "1.3.2"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.2/postgres-lsp-aarch64-apple-darwin.tar.gz"
      sha256 "652c58ebda6f593b62415eb533696d5768a99cbcd8719653700f91384fed51ca"
    end
    on_intel do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.2/postgres-lsp-x86_64-apple-darwin.tar.gz"
      sha256 "a9d093f5aed219fccecaed4bd78e0780bebace705601fd31f1f3723da9a5a608"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.2/postgres-lsp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03199e4be5e7547c245fc019054176420f5b18687ed49ccc3eae529051d97582"
    end
    on_intel do
      url "https://github.com/gmr/postgres-lsp/releases/download/v1.3.2/postgres-lsp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1026e49fe4ba9fcd15d00ed84fb9eb3c622bd0adfca21e369255f7ec45965c04"
    end
  end

  def install
    bin.install "postgres-lsp"
  end

  test do
    assert_match "Language Server for PostgreSQL and PL/pgSQL", shell_output("#{bin}/postgres-lsp --help")
  end
end
