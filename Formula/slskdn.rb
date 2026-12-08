class Slskdn < Formula
  desc "Unofficial slskd fork with batteries-included Soulseek features"
  homepage "https://github.com/snapetech/slskdn"
  license "AGPL-3.0-or-later"
  version "2026120816-slskdn.357"
  url "https://github.com/snapetech-org/slskdN/releases/download/2026120816-slskdn.357/slskdn-main-linux-glibc-x64.zip"
  sha256 "7f06dd1ba87141e59a4c429c209e15eac34f3fdbe7a26a744f10516ff482508c"
  on_macos do
    on_arm do
      url "https://github.com/snapetech-org/slskdN/releases/download/2026120816-slskdn.357/slskdn-main-osx-arm64.zip"
      sha256 "3e41ee0575842d7404d58c1c61a2cba2c45301acb6d134f33c824b1c3399e502"
    end
    on_intel do
      url "https://github.com/snapetech-org/slskdN/releases/download/2026120816-slskdn.357/slskdn-main-osx-x64.zip"
      sha256 "6127bdcd60e66635e1af65b15d1982a067213a8da74c501ae240ef65be9935cb"
    end
  end
  on_linux do
    url "https://github.com/snapetech-org/slskdN/releases/download/2026120816-slskdn.357/slskdn-main-linux-glibc-x64.zip"
    sha256 "7f06dd1ba87141e59a4c429c209e15eac34f3fdbe7a26a744f10516ff482508c"
  end
  def install
    libexec.install Dir["*"]
    (bin/"slskd").write_exec_script libexec/"slskd"
    (bin/"slskdn").write_exec_script libexec/"slskd"
  end
end
