class Clackr < Formula
  desc "Very fast typing trainer for the terminal"
  homepage "https://github.com/Yolooo332/clackr"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Yolooo332/clackr/releases/download/v0.1.0/clackr-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c4e98812fe7d1ef15e8052c8b574108b1d371b4367520e8b62457751541772df"
    end
    on_intel do
      url "https://github.com/Yolooo332/clackr/releases/download/v0.1.0/clackr-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "142fb294836af2be4e28b97366efc6bee77b8a280a3bf07319a3f89f20c50b0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Yolooo332/clackr/releases/download/v0.1.0/clackr-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4eb3d47448bb326e81e8e61d5b5fd54f5897538341618464bda2f1f32aba2c01"
    end
    on_intel do
      url "https://github.com/Yolooo332/clackr/releases/download/v0.1.0/clackr-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da4b38c62448dcd436d834cce81d743a635b65f1e667cb2e05e126c642ec1283"
    end
  end

  def install
    bin.install "clackr"
    man1.install "man/clackr.1"
    bash_completion.install "completions/clackr.bash" => "clackr"
    zsh_completion.install "completions/_clackr"
    fish_completion.install "completions/clackr.fish"
    doc.install "THIRD_PARTY.md", "DATA_SOURCES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clackr --version")
    assert_match "breach", shell_output("#{bin}/clackr --help")
  end
end
