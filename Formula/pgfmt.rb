class Pgfmt < Formula
  desc "A PostgreSQL SQL formatter"
  homepage "https://github.com/gmr/pgfmt"
  version "2.3.5"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.5/pgfmt-aarch64-apple-darwin.tar.gz"
      sha256 "d54af8afd05fd469818fd448a6114a1c289f08e004c0c58acd15ded19e114b23"
    end
    on_intel do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.5/pgfmt-x86_64-apple-darwin.tar.gz"
      sha256 "54922f38d1e63b00facb8c7838b083a90b69d5f2e7bb28020248cd4efcb8fb08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.5/pgfmt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95176a472f77bcd418c8fe900171e0d185845e1e8f4cea8da1216762ff8c6842"
    end
    on_intel do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.5/pgfmt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7333e4d86f367ee8e7f4ccae3537fbb2c00df25d3d12d88172d18fcd6020bdf8"
    end
  end

  def install
    bin.install "pgfmt"
  end

  test do
    assert_match "Format PostgreSQL SQL", shell_output("#{bin}/pgfmt --help")
  end
end
