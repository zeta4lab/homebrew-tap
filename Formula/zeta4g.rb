# Generated from signed release-manifest.json (v0.35.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.35.0/zeta4g-base-0.35.0-linux-aarch64.tar.gz"
      sha256 "64ed3b77d52ccf1e46f667f9df56ce949426da47672fc21ab8cbc1d833a03388"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.35.0/zeta4g-cli-0.35.0-linux-aarch64.tar.gz"
        sha256 "f78674989de8cc0201f92dcd4fd29ce4fafcb3781bba642b08a2d430519f59fb"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.35.0/zeta4g-mcp-0.35.0-linux-aarch64.tar.gz"
        sha256 "911933f61e95ecbf6b502f74f167d0166e4a181269341c39f3ea45aff3b21a0b"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.35.0/zeta4g-index-0.35.0-linux-aarch64.tar.gz"
        sha256 "77fae8f6d0bc814d4fa49b972b6ee0c12f5e1bb58e938ec8e56d6177e0bbf032"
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
