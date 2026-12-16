class Pgfmt < Formula
  desc "A PostgreSQL SQL formatter"
  homepage "https://github.com/gmr/pgfmt"
  version "2.3.7"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.7/pgfmt-aarch64-apple-darwin.tar.gz"
      sha256 "ea00b956127fbc8a182defa5a5600d47a52bf9c02ceea5e94caa84243f934391"
    end
    on_intel do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.7/pgfmt-x86_64-apple-darwin.tar.gz"
      sha256 "6ad06ac9cd2de46b7fc15a2ebcdb06ab2d94a67fb300575617c96f3f021bfdbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.7/pgfmt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3d5b38c2d9fe3c6ad3ac9f1e99e7c31af0b6c65c4ee6660f86afcb6cfdf66d2"
    end
    on_intel do
      url "https://github.com/gmr/pgfmt/releases/download/v2.3.7/pgfmt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c140e9c8333050b4dcf0c641237f7dcad02ae4254514989aa6d48a70286eea8"
    end
  end

  def install
    bin.install "pgfmt"
  end

  test do
    assert_match "Format PostgreSQL SQL", shell_output("#{bin}/pgfmt --help")
  end
end
