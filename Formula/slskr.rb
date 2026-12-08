class Slskr < Formula
  desc "Rust Soulseek daemon with bundled Web UI"
  homepage "https://github.com/snapetech-org/slskr"
  license "AGPL-3.0-only"
  version "0.2.107"

  on_macos do
    on_arm do
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.107/slskr-v0.2.107-aarch64-apple-darwin.tar.gz"
      sha256 "63af46717460db9d3dcb10d318ce5593f647d56d48d6291a0a40c807c0582c4b"
    end
    on_intel do
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.107/slskr-v0.2.107-x86_64-apple-darwin.tar.gz"
      sha256 "5b1d1855b5f47ef2b06a0bec2c09a7dd268e5eecb9cb6f6dc6a8080cdcfe552a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.107/slskr-v0.2.107-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d11e89ee666630d9267ef6f7dafcfabd7f91eff9901a6067b615b444f99efe3"
    else
      url "https://github.com/snapetech-org/slskr/releases/download/v0.2.107/slskr-v0.2.107-x86_64-unknown-linux-musl.tar.gz"
      sha256 "69fc9207706b3fc43561311d5193f0eee98e083917ea4f698139481a8aff2836"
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
