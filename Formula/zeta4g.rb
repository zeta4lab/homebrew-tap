# Generated from signed release-manifest.json (v0.38.1). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-base-0.38.1-darwin-aarch64.tar.gz"
      sha256 "bd00aafcc02dfb25b3175093e6c16fddde8e39c583144b202e21140d46985c4d"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-cli-0.38.1-darwin-aarch64.tar.gz"
        sha256 "c210bc197e034766cf39194bdbc7605336dcca8fcf49315d6f3b7db450dbafbb"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-mcp-0.38.1-darwin-aarch64.tar.gz"
        sha256 "23c966e5ccc17979c05fe670eaac662ab5bab5471ab73a8175151c0a48f05a58"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-index-0.38.1-darwin-aarch64.tar.gz"
        sha256 "df0180a5fdf49990ba1c8b4123a912f4c2d8ee4faa948df3e0ac422c761e3e6e"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-base-0.38.1-linux-aarch64.tar.gz"
      sha256 "f8d0ec8756ef44b5e79613a49a36c7612e6cdd4269c8d30544de9cace41158cf"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-cli-0.38.1-linux-aarch64.tar.gz"
        sha256 "2a687d3c0a4cb49e3d79b64d77c68525572fd1dcccb48dd3519aadf931bf33ce"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-mcp-0.38.1-linux-aarch64.tar.gz"
        sha256 "f91470d92204274e385e04b959d813957c5344f91aadf910d3dc757ab5d40e96"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-index-0.38.1-linux-aarch64.tar.gz"
        sha256 "6868f47ad3aaa60d44d41ed872ea5dd72ff6771f570c0774bb43ce8f81509ddc"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-base-0.38.1-linux-x86_64.tar.gz"
      sha256 "032ab417cca8cc9e904e48ca5e5a6e69071b35a904048cc3883e3d8ebbf2d55f"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-cli-0.38.1-linux-x86_64.tar.gz"
        sha256 "29a400c55bc4956de2b525d57a5c8d3077fd643ac92bc7c80f900be6d2625263"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-mcp-0.38.1-linux-x86_64.tar.gz"
        sha256 "2709ce754f9aefade3feadf1986638368a8f8ca3704e4f67e75a2c457e1bcb83"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.1/zeta4g-index-0.38.1-linux-x86_64.tar.gz"
        sha256 "309d7c05addf67d89f7f1d8280003bc0e3dee0383e5402d34b5deff96d007d36"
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
