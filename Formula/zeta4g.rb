# Generated from signed release-manifest.json (v1.5.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-base-1.5.0-darwin-aarch64.tar.gz"
      sha256 "006e5e461da89089fae844b957dbf623780a3d51b8ce9a2473e9027d3af6b9f2"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-cli-1.5.0-darwin-aarch64.tar.gz"
        sha256 "5fb8058c41e38067c2eb631eafab16ab33e2064914f1a937cbdbe839621cbe24"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-mcp-1.5.0-darwin-aarch64.tar.gz"
        sha256 "6a85a5cedf44eb5f172b78cb08a10b47165d1de1e1c82b926385c6b84a833f3b"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-index-1.5.0-darwin-aarch64.tar.gz"
        sha256 "4e5ce93d286fe569f1fc89eaee872bb90403fcf582232359e89853e1deafca27"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-auth-1.5.0-darwin-aarch64.tar.gz"
        sha256 "30bcb07aa1eec54f35696be848dfd698ed09f96cc1d7578ab95b074c0caff0de"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-base-1.5.0-linux-aarch64.tar.gz"
      sha256 "644712ee1543b91a5a571a9443e654efe73406d8801ad2ff12db7d787573921b"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-cli-1.5.0-linux-aarch64.tar.gz"
        sha256 "cf5b72bb4f976a56b0409f840c881d2c2dbb1249deeeab6c18e0937c222a7785"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-mcp-1.5.0-linux-aarch64.tar.gz"
        sha256 "23fdca1742012e322430a6d7fdb76aab310f814ebaac7abad7e0c35f748abd81"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-index-1.5.0-linux-aarch64.tar.gz"
        sha256 "c609eb8166596e4c23b523b01becb7c164adce404ee6ff9f00ac77199fa06a10"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-auth-1.5.0-linux-aarch64.tar.gz"
        sha256 "9978b10f56785bdb2ce637636397b7657e9dc0cb67f9c18b9d1519d76e3a6a33"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-base-1.5.0-linux-x86_64.tar.gz"
      sha256 "13d3771b7e5aaf58edaccb3a1dc7bdf12825280ee3cd1c726b6c5a27c0030f0f"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-cli-1.5.0-linux-x86_64.tar.gz"
        sha256 "2f8ea1183eda10a41d9ad919096bcca4283d57f7ccb07bbc0b1904a8ed5b0ef4"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-mcp-1.5.0-linux-x86_64.tar.gz"
        sha256 "45ae6f766c793e32a872fa90fde0a72536f6246779199ab647ef7820c509cf74"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-index-1.5.0-linux-x86_64.tar.gz"
        sha256 "2348a8c0e1989ac19b3b30a440bcf701e1a1c12db2ef77338607cbcfe9e45270"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.5.0/zeta4g-auth-1.5.0-linux-x86_64.tar.gz"
        sha256 "aac2138b38f418a98c88024c8f8f71dab4af72d831559ea4d2b774dc5c1cf0d1"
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
