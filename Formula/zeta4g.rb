# Generated from signed release-manifest.json (v1.3.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-base-1.3.0-darwin-aarch64.tar.gz"
      sha256 "f8da83f518007e8b8324a506835b15678725b07e11d8a373ac6d1e6dae2a59e4"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-cli-1.3.0-darwin-aarch64.tar.gz"
        sha256 "a4a7b360ae1cc3c245851f1d4013e1e906b5820aefcfdc48dcc0a0183e8a767c"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-mcp-1.3.0-darwin-aarch64.tar.gz"
        sha256 "99cb5c4e65dc526170270c3d17306cb3f50d6db9d4aaf0f6c5f703693706427c"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-index-1.3.0-darwin-aarch64.tar.gz"
        sha256 "cc71219be3771edc0358e6dad485cc0079aa1e7ff9d632e492417905a20a2a47"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-auth-1.3.0-darwin-aarch64.tar.gz"
        sha256 "3e7dc53072917baf9ca7fcdc12da4b51377f5eb2460d88d93ccae1fcaa31f203"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-base-1.3.0-linux-aarch64.tar.gz"
      sha256 "2d5dc15df47ffadb3c22296ac8d6a2c18a8efff37a91bbf6f555beb95c7aba34"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-cli-1.3.0-linux-aarch64.tar.gz"
        sha256 "525dca8cc4c135ef3e19afbca5a0de93dd2698b24103ab977c4606df87f017ed"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-mcp-1.3.0-linux-aarch64.tar.gz"
        sha256 "25ba9ca1206174051c379994ba6e6f57f9c2fc63459c3b242044a891ab2ae367"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-index-1.3.0-linux-aarch64.tar.gz"
        sha256 "3ee9a691b78cfb0265459d0e56db88981d44e4796d2bb0032aaddedabfdf924e"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-auth-1.3.0-linux-aarch64.tar.gz"
        sha256 "fcea64f0acd5ba2ff4329f679279842d5262a04e713dc7f5d4737fd4d25a94c3"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-base-1.3.0-linux-x86_64.tar.gz"
      sha256 "6d7f77f0e1c70264d2fc23636e3e3ad1967afdddeeac603e9e552e7b2ff72df0"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-cli-1.3.0-linux-x86_64.tar.gz"
        sha256 "7d59a7f8a1276514389a5c50ab8d93fd0ec60ef38ffd345f879c5a291c7a9049"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-mcp-1.3.0-linux-x86_64.tar.gz"
        sha256 "635d9f691f0f91a40caa375b1265fce67a6aaac17c811f96d0f01e5cd18d9325"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-index-1.3.0-linux-x86_64.tar.gz"
        sha256 "bab6a80c8a736865e661cc17464bfce5b77a8dc79ab8427def793c21e4de3616"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.0/zeta4g-auth-1.3.0-linux-x86_64.tar.gz"
        sha256 "80a2f28aa7b23e72d595c7b0a7594e91d1a1afe622bdf895b0affba15adaadf4"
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
