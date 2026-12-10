class Slskr < Formula
  desc "Rust Soulseek daemon with bundled Web UI"
  homepage "https://github.com/snapetech-org/slskr"
  license "AGPL-3.0-only"
  version "0.2.108"

  on_macos do
    on_arm do
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.108/slskr-v0.2.108-aarch64-apple-darwin.tar.gz"
      sha256 "d9703a987d15f3836ad37322fcfc7c8ffeeaf8eb3344b8f6eeb09f4e244e527c"
    end
    on_intel do
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.108/slskr-v0.2.108-x86_64-apple-darwin.tar.gz"
      sha256 "8bb2b927e22490608540fc23bbeed8968465c12ee4fd6b0bf949882a74e00d6a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.108/slskr-v0.2.108-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f13e26e34009f28068dbaa16bcae3e3198404ebf1e36d7ca4a3a34ae98c92e96"
    else
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.108/slskr-v0.2.108-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f92af34dfad53ef670f13204e6e679380d7f453ced649a2cb6bf8b0bc75d1f88"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"slskr"
  end

  test do
    assert_path_exists libexec/"slskr"
    assert_path_exists libexec/"web/build/index.html"
    assert_match "slskr", shell_output("#{bin}/slskr version")
  end
end
