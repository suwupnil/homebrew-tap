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
      sha256 "PLACEHOLDER_MACOS_ARM64" # macos-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.0/newnewton-mcp-v1.5.0-macos-x86_64.tar.gz"
      sha256 "PLACEHOLDER_MACOS_X86_64" # macos-x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.0/newnewton-mcp-v1.5.0-linux-arm64.tar.gz"
      sha256 "PLACEHOLDER_LINUX_ARM64" # linux-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.0/newnewton-mcp-v1.5.0-linux-x86_64.tar.gz"
      sha256 "PLACEHOLDER_LINUX_X86_64" # linux-x86_64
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
