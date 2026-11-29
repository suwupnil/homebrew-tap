class NewnewtonMcp < Formula
  desc "Unified CLI, TUI dashboard & MCP server for Newton School of Technology"
  homepage "https://github.com/suwupnil/newNewton"

  head do
    url "https://github.com/suwupnil/newNewton.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.1/newnewton-mcp-v1.5.1-macos-arm64.tar.gz"
      sha256 "90c1110ac1585333a11790995568a2b610e72fa981f30acb99d0a96973667738" # macos-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.1/newnewton-mcp-v1.5.1-macos-x86_64.tar.gz"
      sha256 "49621870f9287c9794972944b043660c1726c0cb34bada89952eb03b3f119ca9" # macos-x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.1/newnewton-mcp-v1.5.1-linux-arm64.tar.gz"
      sha256 "1d5c14e5f363136183b9927922e6d2a81ce40f9eae596063ad50c740e2387477" # linux-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.1/newnewton-mcp-v1.5.1-linux-x86_64.tar.gz"
      sha256 "be1d7f126f6d2fb5f76a2b0d628ed577d7369aaa30c328560af350790a204ad2" # linux-x86_64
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
