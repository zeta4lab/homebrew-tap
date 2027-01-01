# Generated from signed release-manifest.json (v1.11.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-base-1.11.0-darwin-aarch64.tar.gz"
      sha256 "f0dc511a83920f3ad0e15290e9e6a5b2dd0a9e821a7147ff5b962a7ac9a9b7b7"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-cli-1.11.0-darwin-aarch64.tar.gz"
        sha256 "4726e1343f9455d3474522fd42d01e5bae777a84e1013e9da9593b79cad0f52e"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-mcp-1.11.0-darwin-aarch64.tar.gz"
        sha256 "3706f96d65ef03b455d961cfea3ae522a4daa6c9ee13c568aff03f17f392c942"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-index-1.11.0-darwin-aarch64.tar.gz"
        sha256 "d0b74802ec292f33edd55d725a147814bf2b7c02bedd4ebfd9b69a90dcca0d63"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-auth-1.11.0-darwin-aarch64.tar.gz"
        sha256 "f56cdcf5c30b546c29596b8a00a775f3b7c54ac27fc7f4243f09b3855f18bf11"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-base-1.11.0-linux-aarch64.tar.gz"
      sha256 "75fda62e3f0acb23ce69431d75d86933f841e74ee2d0028735f12f726ae55813"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-cli-1.11.0-linux-aarch64.tar.gz"
        sha256 "05ee3a5de970173ce1082e7155fddd64d5fc1443d44aaa131a461a8846ea83a3"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-mcp-1.11.0-linux-aarch64.tar.gz"
        sha256 "5423b535673ce8e46c5621aae51b23978d500a94f8264da17bc296be36e010c8"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-index-1.11.0-linux-aarch64.tar.gz"
        sha256 "9a16f8e8f6753f5c9dd7eedde907be3a781d357247a634acf75ee737e65211ef"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-auth-1.11.0-linux-aarch64.tar.gz"
        sha256 "8bfd2964b7a870f6a6c246a7ff893dfc93e9d7582bae8f37bc71b5f873f1578b"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-base-1.11.0-linux-x86_64.tar.gz"
      sha256 "ad3387e32549d04c472cc66b34dbde2e4bfdacfa1d8dc7440ec28bf80c2bbbde"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-cli-1.11.0-linux-x86_64.tar.gz"
        sha256 "649df8fc079ea79c85eee32237603762133224d8332f7a380f5cd12e515b6e59"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-mcp-1.11.0-linux-x86_64.tar.gz"
        sha256 "033faa0a4b8a1656b8dadfb8d9449cd2e668195b1e9c86900e326a6a4cf43527"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-index-1.11.0-linux-x86_64.tar.gz"
        sha256 "68da6c37cfbc054680131665d7166032ccf7d981e47467752fb6fc79c919358b"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.11.0/zeta4g-auth-1.11.0-linux-x86_64.tar.gz"
        sha256 "d977bbec8e92a6fcd7106d97d0c238831f71983a604bbb3b6a3bf9d3d1888b3e"
      end
    end
  end

  def install
    (libexec/"zeta4g-brew-home").write "1"
    bin.install "bin/zeta4gd"
    doc.install Dir["docs/*"]
    doc.install "README.md" if File.exist?("README.md")

    resource("z4g").stage do
      bin.install "bin/z4g"
      (doc/"cli").install Dir["docs/*"]
    end

    resource("zeta4g-mcp").stage do
      bin.install "bin/zeta4g-mcp"
      (doc/"mcp").install Dir["docs/*"]
    end

    resource("zeta4g-index").stage do
      bin.install "bin/zeta4g-index"
      (doc/"index").install Dir["docs/*"]
    end

    resource("zeta4g-auth").stage do
      bin.install "bin/zeta4g-auth"
      (doc/"auth").install Dir["docs/*"]
    end
  end

  post_install_steps do
    mkdir_p "zeta4g", base: :var
    mkdir_p "log/zeta4g", base: :var
    set_permissions "zeta4g", "0700", base: :var, recursive: false
    set_permissions "log/zeta4g", "0700", base: :var, recursive: false
  end

  service do
    run [
      opt_bin/"zeta4gd",
      "--config-dir",
      var/"zeta4g/config",
      "--data-dir",
      var/"zeta4g/databases",
      "--log-dir",
      var/"log/zeta4g",
    ]
    environment_variables ZETA4G_HOME: var/"zeta4g"
    keep_alive true
    working_dir var/"zeta4g"
    log_path var/"log/zeta4g/stdout.log"
    error_log_path var/"log/zeta4g/stderr.log"
  end

  def caveats
    <<~EOS
      Base v2 enrollment requires email verification. The server renews automatically.
      Keep existing internal v1 registrations in place.

      Local development quick start (preserves existing data):
        ZETA4G_HOME=#{var}/zeta4g z4g server init --edition base
        ZETA4G_HOME=#{var}/zeta4g z4g setup
        ZETA4G_HOME=#{var}/zeta4g z4g setup --status
        ZETA4G_HOME=#{var}/zeta4g zeta4gd --profile local-test --no-auth

      Background service (after configuring #{var}/zeta4g/config/server.toml):
        brew services start zeta4g

      MCP stdio bridge (local-test; spawned on demand by Claude Code / Codex / Antigravity):
        command: #{opt_bin}/zeta4g-mcp
        args:    ["--server-url", "http://127.0.0.1:9044", "--edition", "base", "--profile", "local-test", "--no-auth"]

      GraphRAG indexer (local corpus ingestion & query embedding):
        #{opt_bin}/zeta4g-index dir ./docs --pattern '*.md' --database zeta4g --index knowledge --mode graphrag
        #{opt_bin}/zeta4g-index reindex ./docs --strategy incremental --dry-run
        #{opt_bin}/zeta4g-index embed "search query" --json

      Review the server LICENSE included with this version.
      Registration is for your own use. Obtain separate written permission
      before offering third-party SaaS, hosting, managed or cloud services.
      The tap's Apache-2.0 license applies to the formula definitions.

      License and third-party notices are installed under:
        #{doc}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zeta4gd --version")
    assert_match version.to_s, shell_output("#{bin}/z4g --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-mcp --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-index --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-auth --version")
  end
end
