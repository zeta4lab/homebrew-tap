# Generated from signed release-manifest.json (v0.39.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-base-0.39.0-darwin-aarch64.tar.gz"
      sha256 "bde4c6600487dd669b7ab2c6534f6b854fa2e391d4f5ddd808bec6beb958f9fe"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-cli-0.39.0-darwin-aarch64.tar.gz"
        sha256 "baccbd052444ced6829e66a2d13861ca87c853ff0de982d85bb392c3abed952c"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-mcp-0.39.0-darwin-aarch64.tar.gz"
        sha256 "6410205dafc98165932c0de4fa6eaf8757c5b34aaba9456700cadf14938b29c0"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-index-0.39.0-darwin-aarch64.tar.gz"
        sha256 "de663472cfb750a84d7bded55e9641d623b0f79f1d38cd179a4928f0de631788"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-base-0.39.0-linux-aarch64.tar.gz"
      sha256 "b881f18f793e78d1fdf6cdad462bf0e868e8e44305fae72246509b3dfcadf6d5"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-cli-0.39.0-linux-aarch64.tar.gz"
        sha256 "a84e3b1f05bf93925f4aec07a086fad8e2033fde27eddae95afe41832e8d643e"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-mcp-0.39.0-linux-aarch64.tar.gz"
        sha256 "dbadd315112e96c13f271f1d078260a0e1c54ce232d61d452e6244313f0eb1bd"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-index-0.39.0-linux-aarch64.tar.gz"
        sha256 "4016a56c8e065008661a4005e380648b350b910a58a923cd00bc349cfb5e7b28"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-base-0.39.0-linux-x86_64.tar.gz"
      sha256 "cc8c0a61025ddd82b17eec3a3aacc95b3580e957e2ba363eebcb737a32e6c814"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-cli-0.39.0-linux-x86_64.tar.gz"
        sha256 "9fd64d1772034057d441d9daffdb6283ef6719036f0115b8b26d435a7a63617a"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-mcp-0.39.0-linux-x86_64.tar.gz"
        sha256 "abf23f8f1aabcb0495395c74d172d338d86585dafb1f7c87eccaa653953c9ee1"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.39.0/zeta4g-index-0.39.0-linux-x86_64.tar.gz"
        sha256 "8ddc6a747796fc973bf859736998aae6162c1acb7f2a99bb4790eb916c81716e"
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
