class Bld < Formula
  desc "Fast, minimal macOS archiver & Metal blood-tank treemap written in Blood"
  homepage "https://bldzip.web.app"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/suwupnil/bld/releases/download/v0.1.0/bld-v0.1.0-arm64-macos.tar.gz"
      sha256 "da4e01e4ea905c9fef5ed139c3aa14aa1217ff09520be3cbd2d50d7ffb64e001"
    end
  end

  def install
    bin.install "bld"
    prefix.install "bld.app"
  end

  def caveats
    <<~EOS
      bld.app has been installed to:
        #{prefix}/bld.app

      To launch the GUI or add it to /Applications:
        open "#{prefix}/bld.app"
        ln -s "#{prefix}/bld.app" /Applications/bld.app
        # or copy: cp -R "#{prefix}/bld.app" /Applications/bld.app

      Because bld.app is ad-hoc signed, if Gatekeeper prompts on first launch:
        xattr -dr com.apple.quarantine "#{prefix}/bld.app"
    EOS
  end

  test do
    assert_match "bld 0.1.0", shell_output("#{bin}/bld --version")
    formats = shell_output("#{bin}/bld formats --json")
    assert_match '"event":"formats"', formats
    assert_match '"name":"zip"', formats
    assert_predicate prefix/"bld.app/Contents/MacOS/bld", :executable?
  end
end
