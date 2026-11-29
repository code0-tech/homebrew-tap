class Codezero < Formula
  desc "CLI setup wizard for running CodeZero locally"
  homepage "https://codezero.build"
  version "0.0.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-macos-x86_64.tar.gz"
      sha256 "e93a3bc5d0c74beb2115644c543b021435a29f3a586bb29b80a78b21429394d5"
    end

    on_arm do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-macos-arm64.tar.gz"
      sha256 "8b83f836d74a9f8f84c663bf8c0f92ca98767f71c7e1a4f4df14176287f12e43"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-linux-x86_64.tar.gz"
      sha256 "56179f13476b066f3d9dc0b972acf93ec71f128891fa685d0d143cd2c2f882e6"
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
