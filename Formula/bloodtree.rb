class Bloodtree < Formula
  desc "Fast drop-in rewrite of tree v2.3.2 in pure Blood"
  homepage "https://github.com/suwupnil/bloodtree"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/suwupnil/bloodtree/releases/download/v0.1.0/bloodtree-v0.1.0-macos-arm64.tar.gz"
      sha256 "a92912b8939e0873fdded19d01e8e08cad3768c37550b65a0647c779f0458e48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suwupnil/bloodtree/releases/download/v0.1.0/bloodtree-v0.1.0-linux-arm64.tar.gz"
      sha256 "dd45e37d79a655fa6308107f384c81f8509579a2c99d838752020fa6db4fd3a1"
    end
    on_intel do
      url "https://github.com/suwupnil/bloodtree/releases/download/v0.1.0/bloodtree-v0.1.0-linux-x86_64.tar.gz"
      sha256 "e0cb1afd109697dbda8782ded43b6bd25e0a08998c31397c751adf66c60c72b3"
    end
  end

  def install
    bin.install "bloodtree"
  end

  test do
    assert_match "tree v2.3.2", shell_output("#{bin}/bloodtree --version")
    (testpath/"a").mkpath
    (testpath/"a/file.txt").write("hi\n")
    assert_match "file.txt", shell_output("#{bin}/bloodtree #{testpath}")
  end
end
