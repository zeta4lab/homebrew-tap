# Generated from signed release-manifest.json (v1.4.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-base-1.4.0-darwin-aarch64.tar.gz"
      sha256 "c79fad721849931a5a2e438ab6b59901281d7e26af1b527f74a889c2fda1a1fb"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-cli-1.4.0-darwin-aarch64.tar.gz"
        sha256 "43905fd90305ab5126412718c5ef063effc3d752059bfa0157f3b65d0024160f"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-mcp-1.4.0-darwin-aarch64.tar.gz"
        sha256 "70dce4ebd0d3be30ddef2cdd7865a0bdc41738f133b416af42bd8a2000065cf1"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-index-1.4.0-darwin-aarch64.tar.gz"
        sha256 "aa544aceb36df6e468745367e6dcf27ddc65aefab6c14fb8f17216ababb0d366"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-auth-1.4.0-darwin-aarch64.tar.gz"
        sha256 "463b1a4f36d78b19dc6797376039d49054a23680e1ac70329ceeb950815c2c70"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-base-1.4.0-linux-aarch64.tar.gz"
      sha256 "ae40fd5bbc568af085b2b9506fb534390f7d713b83b7f454aa22c17457f2c908"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-cli-1.4.0-linux-aarch64.tar.gz"
        sha256 "6424ad9f91d60a2f036da0520cade7e1c38e2ba0d4702b6d8d4088f67147a3fa"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-mcp-1.4.0-linux-aarch64.tar.gz"
        sha256 "e999d983d3568b7c0b842e7aef942b99ac50f6378830423746a23a31c0825c5c"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-index-1.4.0-linux-aarch64.tar.gz"
        sha256 "ccd78a2e88de9d544e46569198b0c76f1085121a31ef4cb9440d09e347f8885b"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-auth-1.4.0-linux-aarch64.tar.gz"
        sha256 "3cc2d7d9356670d180c78be96705b81539c6686deb0914b6384bd9684713bfba"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-base-1.4.0-linux-x86_64.tar.gz"
      sha256 "b056fa1fd941f731fdfcc274a208b180b0999cdd3c5a801e2a69014d17bb6825"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-cli-1.4.0-linux-x86_64.tar.gz"
        sha256 "c9c9a7eb6c943ed6fe865c80eb4b4bb3391867e45934f555eff2e561974efb05"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-mcp-1.4.0-linux-x86_64.tar.gz"
        sha256 "12b0b47205c85e96f0cbccec6dcd608e903f8f96f471afb4ba5ba52c6346fa42"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-index-1.4.0-linux-x86_64.tar.gz"
        sha256 "8b64feabce712992464a4e8d519ec683de33345ff9fba6796573d04f29447c23"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.4.0/zeta4g-auth-1.4.0-linux-x86_64.tar.gz"
        sha256 "927f6758b1f088acaebf7de6b918438ee7e685e80004984b2bd0f8f3053c6fec"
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
