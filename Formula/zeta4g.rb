# Generated from signed release-manifest.json (v1.1.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-base-1.1.0-darwin-aarch64.tar.gz"
      sha256 "6fd31dbcd1fb3ab5413d7294ffaff95573dfa5443d3124a632bc561a9359cac7"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-cli-1.1.0-darwin-aarch64.tar.gz"
        sha256 "52ca6c55791b39a6fadc0c73e6db1a62bf044c8c9db4fcb17b9aead817d07966"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-mcp-1.1.0-darwin-aarch64.tar.gz"
        sha256 "722752986f690509c99611c17caac55859857ddd5a572373bf218f59252a72ce"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-index-1.1.0-darwin-aarch64.tar.gz"
        sha256 "49d01dd6f13165de7ab5bee405e0183608477ce222023a92b8c80b109236da11"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-base-1.1.0-linux-aarch64.tar.gz"
      sha256 "160d0b60e0e17bbd18f4db9efae93f5a87116fcabf5c252dbb3c46c7f5a07330"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-cli-1.1.0-linux-aarch64.tar.gz"
        sha256 "a8d98296b23f1818a775b4497faed46af66f363913e2399cdbbbd981ceef1c35"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-mcp-1.1.0-linux-aarch64.tar.gz"
        sha256 "ace8ce41836a2c714dff0ac92c60fa7b917ad708410ede3144d829b6acc13ec8"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-index-1.1.0-linux-aarch64.tar.gz"
        sha256 "5e34f0266db612b5e50bc554803c6563f402a467af50cc322dbd6c56c291e7c5"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-base-1.1.0-linux-x86_64.tar.gz"
      sha256 "de4e547bc64dd3b787ac1ab0604c73ce29c9f76a60a6e385ca1e9ad0fc0c7793"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-cli-1.1.0-linux-x86_64.tar.gz"
        sha256 "8cd1df1c9935cb0e44ce71308416b4679a5d7b4d7639be328b5704c2389ffe67"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-mcp-1.1.0-linux-x86_64.tar.gz"
        sha256 "02a31cfcf192d7cd09341c0ecb1f2fad078e8ea146218fa302e32ca5f2f7173a"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.1.0/zeta4g-index-1.1.0-linux-x86_64.tar.gz"
        sha256 "ca780debe67e80cb291b19677e1319c230073946d552cee3d8b12a4e26ee2e3b"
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
  end
end
