class NewnewtonMcp < Formula
  desc "Unified CLI, TUI dashboard & MCP server for Newton School of Technology"
  homepage "https://github.com/suwupnil/newNewton"

  head do
    url "https://github.com/suwupnil/newNewton.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.2/newnewton-mcp-v1.5.2-macos-arm64.tar.gz"
      sha256 "788f6149762a2ae7c00cbd9470e72a289ebdf9b1e18675a37bcd829e6b4537ae" # macos-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.2/newnewton-mcp-v1.5.2-macos-x86_64.tar.gz"
      sha256 "e9b1c071da901cfb7764b6ef2db4a0d214a8809b43b992d87abff0f6cddc3c90" # macos-x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.2/newnewton-mcp-v1.5.2-linux-arm64.tar.gz"
      sha256 "8872607b1858b6c041a5ad728103ec6c49f1228f439ac405b4f908d61911ca7d" # linux-arm64
    end
    on_intel do
      url "https://github.com/suwupnil/newNewton/releases/download/v1.5.2/newnewton-mcp-v1.5.2-linux-x86_64.tar.gz"
      sha256 "14c63712ac20b9219d9ee5f3219a19830f4aae5a9b95c61ad617710880e05dfb" # linux-x86_64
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
