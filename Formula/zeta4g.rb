# Generated from signed release-manifest.json (v1.0.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-base-1.0.0-darwin-aarch64.tar.gz"
      sha256 "2c202d280500837b39d589b52cb5b79c171b11c01893a127b4189bb2914561fb"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-cli-1.0.0-darwin-aarch64.tar.gz"
        sha256 "899c713c5a0182d8ee85fc94d819b7506502324794d645893c04b2b4b15498d5"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-mcp-1.0.0-darwin-aarch64.tar.gz"
        sha256 "a7dccd4e03262f67046979ec17cad3a0290f47a508a9d66f6f67e5c755c34ab2"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-index-1.0.0-darwin-aarch64.tar.gz"
        sha256 "50ca25eb9e82a83b049bf9880e9d31897e42223d7b7d034e6c851bfe378360a4"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-base-1.0.0-linux-aarch64.tar.gz"
      sha256 "44023a594712b18becb2a9e7aadf60cd7e4ae5236fe8d716b042f2062d9c70db"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-cli-1.0.0-linux-aarch64.tar.gz"
        sha256 "4657871ae28ea634e8f1d8c5ac3285e6512968d79c8e0c0524adbdadef70992c"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-mcp-1.0.0-linux-aarch64.tar.gz"
        sha256 "59a5974dbf38096f34965d4a771e185e5bc3f718078a27465bd12401a0cf96c9"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-index-1.0.0-linux-aarch64.tar.gz"
        sha256 "e8d71ecf8cd1ac063317ddc20191eb1b362b7670a23fc922e335dac0f5c2510e"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-base-1.0.0-linux-x86_64.tar.gz"
      sha256 "612d7077b614287795ee73dcb41b895bb9a9e243289235d05e48b7a9047c057d"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-cli-1.0.0-linux-x86_64.tar.gz"
        sha256 "6635e193baa497ab696690d4bc9ccc1e1f6f394a36aeff37274b85f407ec9bd0"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-mcp-1.0.0-linux-x86_64.tar.gz"
        sha256 "57252a35b2a6d8ba3f19d4eec0a5dce841d65412ad3124a3d7930e5dbc4cb8b2"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.0/zeta4g-index-1.0.0-linux-x86_64.tar.gz"
        sha256 "781d9fcdf1de4da2e9bb877c40ab60a8b5fb672ed1d45c21ad42fe574f50b99c"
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

      License and third-party notices are installed under:
        #{doc}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zeta4gd --version")
    assert_match version.to_s, shell_output("#{bin}/z4g --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-mcp --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-index --version")
  end
end
