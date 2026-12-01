class Codezero < Formula
  desc "CLI setup wizard for running CodeZero locally"
  homepage "https://codezero.build"
  version "0.0.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-macos-x86_64.tar.gz"
      sha256 "39b1afb26ec76586864079a43f2a092beeb4ad3e335ccd410916ce66c0c36ca4"
    end

    on_arm do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-macos-arm64.tar.gz"
      sha256 "15d4150babf91b4d09c6703d5dac89e143dca6e89e30c69ed0b5c3ff08b01a4c"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-linux-x86_64.tar.gz"
      sha256 "b8ade555f9cd262747a8f239082001ba33018d46c7230ba74f2dd2c4f01fc0e5"
    end
  end

  def install
    bin.install "codezero"
  end

  def caveats
    <<~EOS
      codezero runs CodeZero with Docker. You need Docker with the Compose v2
      plugin (`docker compose version` should work), e.g. Docker Desktop:
        brew install --cask docker
    EOS
  end

  test do
    assert_match "codezero", shell_output("#{bin}/codezero --version")
  end
end
