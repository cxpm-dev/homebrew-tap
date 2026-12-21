class Cxpm < Formula
  desc "All-in-one C++ toolchain: create, build, run, test and add libraries"
  homepage "https://cxpm.dev"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.1.0/cxpm-aarch64-apple-darwin.tar.gz"
      sha256 "8a4f2f3f4a049274a338481f66dd05e46dd216f9710b567fd79d7a434d53dace"
    end
    on_intel do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.1.0/cxpm-x86_64-apple-darwin.tar.gz"
      sha256 "2bdce1056f69ecfeeafc29724919d733b3eb202520ed2b6f46b114292f9f5f84"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.1.0/cxpm-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4cc8afae62778e2ffaf5ac68582978e900155f5be63d31597a8bd3c45697da02"
    end
  end

  depends_on "cmake"
  depends_on "ninja"
  depends_on "pkgconf"

  def install
    bin.install "cxpm"
  end

  test do
    assert_match "cxpm #{version}", shell_output("#{bin}/cxpm --version")
  end
end
