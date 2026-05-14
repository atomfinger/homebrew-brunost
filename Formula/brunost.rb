class Brunost < Formula
  desc "A programming language with Nynorsk syntax and Norwegian soul"
  homepage "https://github.com/atomfinger/brunost"
  license "MIT"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/atomfinger/brunost/releases/download/v#{version}/brunost-macos-aarch64"
      sha256 "b7395bdbefcf41e83f80d6a8524731956092d3c40652f0f7efc85fc6c98b8807"
    end
    on_intel do
      url "https://github.com/atomfinger/brunost/releases/download/v#{version}/brunost-macos-x86_64"
      sha256 "76d2a5da5d211c40d495a18870a151b37868cf784452d040fdf025ed33763d1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atomfinger/brunost/releases/download/v#{version}/brunost-linux-aarch64"
      sha256 "21182b414f7c66b1e7d69310d8b2630dda3ba51f9f655a669db026209a06ee1b"
    end
    on_intel do
      url "https://github.com/atomfinger/brunost/releases/download/v#{version}/brunost-linux-x86_64"
      sha256 "e7976bc0745156846e7c3dc1f00c9c0ceb1766653b48a2c44b42f919b70b6cd5"
    end
  end

  def install
    bin.install Dir["brunost-*"].first => "brunost"
  end

  test do
    (testpath/"hei.brunost").write(<<~BRUNOST)
      bruk terminal
      terminal.skriv("hei frå brunost")
    BRUNOST
    assert_equal "hei frå brunost\n", shell_output("#{bin}/brunost hei.brunost")
  end
end
