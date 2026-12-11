# Generated from signed release-manifest.json (v0.36.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.36.0/zeta4g-base-0.36.0-linux-aarch64.tar.gz"
      sha256 "955eee88aa0e303af069375906bc9008e8780e7a0ce70d286be81b3bad7fc545"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.36.0/zeta4g-cli-0.36.0-linux-aarch64.tar.gz"
        sha256 "b004f5aad5d2a28384b6438d5cc70afbb38a63b857ecc755242d0aa08201ccf0"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.36.0/zeta4g-mcp-0.36.0-linux-aarch64.tar.gz"
        sha256 "63bad2eabd348f89d2c405b6afd774fd59735975312287a1acdcff13473fbe0f"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.36.0/zeta4g-index-0.36.0-linux-aarch64.tar.gz"
        sha256 "1264d66e5ae4dfca07bf8e1ace6cc2f8c963c79227613b7104bea6fe838cede5"
      end
    end
  end

  def install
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
      Zeta4G Base Edition server (zeta4gd) requires a free offline registration
      license before starting. Contact zeta4lab@gmail.com and place the file at:
        #{var}/zeta4g/registration.json
      or set ZETA4G_REGISTRATION_FILE.

      Local development quick start (safe to re-run; preserves existing data):
        ZETA4G_HOME=#{var}/zeta4g z4g server init --edition base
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
