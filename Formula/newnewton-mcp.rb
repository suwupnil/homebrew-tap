class NewnewtonMcp < Formula
  desc "Unified CLI, TUI dashboard & MCP server for Newton School of Technology"
  homepage "https://github.com/suwupnil/newNewton"

  head do
    url "https://github.com/suwupnil/newNewton.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.21/newnewton-mcp-v1.5.21-macos-arm64.tar.gz"
      sha256 "6934edd075f9e6de52e167968e33050fe6dbd2a049760854d37488c82016b894" # macos-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.21/newnewton-mcp-v1.5.21-macos-x86_64.tar.gz"
      sha256 "987ea24e575a5a4451a7ad33d4440ea64c022328e858d0833bfacca71f6b66db" # macos-x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.21/newnewton-mcp-v1.5.21-linux-arm64.tar.gz"
      sha256 "ad1823b9ddf4ff30d6a6d966560ae24cabf642f6a398ee0c84fc0faf84ceb74a" # linux-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.21/newnewton-mcp-v1.5.21-linux-x86_64.tar.gz"
      sha256 "e764320dbc26e3b0f4dee28a73b9ce4db7cfea42331f2d9e2d72272bc264bf87" # linux-x86_64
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
