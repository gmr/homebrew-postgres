class Pgfmt < Formula
  desc "A PostgreSQL SQL formatter"
  homepage "https://github.com/gmr/pgfmt"
  version "2.3.6"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.6/pgfmt-aarch64-apple-darwin.tar.gz"
      sha256 "a3e8507007ea88e7ceb3963ff45f9e8c90141c1286cef24a3ab90e4fd27ecd65"
    end
    on_intel do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.6/pgfmt-x86_64-apple-darwin.tar.gz"
      sha256 "94f51ac9b6b950763c46b01ffb4e7e056e41c786847a0f6033a0cd1b9237c2da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.6/pgfmt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b810a18aba3457b557d7fe4e20cfc1918ea2714919cfcfb987bbc3cdf6094042"
    end
    on_intel do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.6/pgfmt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "212e526bcf75e54a6def3b005a0d68e597bde965fb4cc78bc1ef4470542a99a3"
    end
  end

  def install
    bin.install "pgfmt"
  end

  test do
    assert_match "Format PostgreSQL SQL", shell_output("#{bin}/pgfmt --help")
  end
end
