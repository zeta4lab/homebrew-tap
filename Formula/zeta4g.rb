# Generated from signed release-manifest.json (v1.0.1). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-base-1.0.1-darwin-aarch64.tar.gz"
      sha256 "8bd3adb1d9fc29c4efa6e8e3f25c5c9381911ee802ae2e2c260dd82f1f9d7336"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-cli-1.0.1-darwin-aarch64.tar.gz"
        sha256 "f24f0a9c97108dfa391c98033daf9507210c8fe0c42bd3feef1603a92f1114b4"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-mcp-1.0.1-darwin-aarch64.tar.gz"
        sha256 "0c88f8f30f5296995d589e908746a3fca77912f5888fda8a06a6b11eaf6067b6"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-index-1.0.1-darwin-aarch64.tar.gz"
        sha256 "1792f0076109efbb35afb5c87af87f7f00829ca45ab96af800d20fefa3f9a23c"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-base-1.0.1-linux-aarch64.tar.gz"
      sha256 "54da602d32eea81767aa2b8a65621f3b03532b4b65d284a28a2c22b4cb632649"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-cli-1.0.1-linux-aarch64.tar.gz"
        sha256 "6bed24088f109628f4cdb73451fb65867f84eeccc4fd47c46ec1423e969935d9"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-mcp-1.0.1-linux-aarch64.tar.gz"
        sha256 "28833e5d7328709c1b8ecb5f48432a2c3e69ca9dc5f8f6238acced19e43843b7"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-index-1.0.1-linux-aarch64.tar.gz"
        sha256 "50e269d2b6e209f3c987041fa38c36a2c3915b517ee756ff18b9a82112d7c37e"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-base-1.0.1-linux-x86_64.tar.gz"
      sha256 "981fb62724b043b1c8b3aacf57d9d231c2ec7ff3ba922870a397b5e10a8c6c87"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-cli-1.0.1-linux-x86_64.tar.gz"
        sha256 "d473dd26d69817fa76bfeb8952fdb7178b0312fd272839b28308d62cdac5b39f"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-mcp-1.0.1-linux-x86_64.tar.gz"
        sha256 "af370d85017503869ddd4eb505e9b7f5bbd54ffe0b2aa33b78c0d67307488fd2"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.1/zeta4g-index-1.0.1-linux-x86_64.tar.gz"
        sha256 "ede554c415e4047214e75985ac209d281e710360916ee56d895203b1b075cf76"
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
