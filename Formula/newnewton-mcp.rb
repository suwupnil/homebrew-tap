class NewnewtonMcp < Formula
  desc "Unified CLI, TUI dashboard & MCP server for Newton School of Technology"
  homepage "https://github.com/suwupnil/newNewton"

  head do
    url "https://github.com/suwupnil/newNewton.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.0/newnewton-mcp-v1.5.0-macos-arm64.tar.gz"
      sha256 "d8d42a33509889d853690e65763cb86f967bc85e94c432cb59e37394ecfb727e" # macos-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.0/newnewton-mcp-v1.5.0-macos-x86_64.tar.gz"
      sha256 "49bf71c3a2f78403d60d3eaf211d4e4d4551082e9185deabd78ee81b06f3beb9" # macos-x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.0/newnewton-mcp-v1.5.0-linux-arm64.tar.gz"
      sha256 "9814d721ef2d5e6c82b1beb53bfd13951ad7227aaf4ef4a5b7d0709c6104b916" # linux-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.0/newnewton-mcp-v1.5.0-linux-x86_64.tar.gz"
      sha256 "611caa5933af0161058b917879ab756d2411da329ccd7e0e14d14eedcf032d04" # linux-x86_64
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "mcp-server")
    else
      bin_name = if File.exist?("newnewton")
        "newnewton"
      elsif File.exist?("newnewton-mcp")
        "newnewton-mcp"
      elsif File.exist?("newton-mcp-server")
        "newton-mcp-server"
      else
        odie "No recognized binary found in archive"
      end
      bin.install bin_name => "newnewton"
    end

    bin.install_symlink bin/"newnewton" => "newnewton-mcp"
    bin.install_symlink bin/"newnewton" => "newton-mcp-server"
  end

  test do
    assert_path_exists bin/"newnewton"
    assert_predicate bin/"newnewton", :executable?
    assert_match "newnewton", shell_output("#{bin}/newnewton --version")
  end
end
