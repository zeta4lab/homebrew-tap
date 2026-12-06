# Generated from signed release-manifest.json (v0.33.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base edition), CLI, and MCP bridge"
  homepage "https://zeta4.net"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.33.0/zeta4g-base-0.33.0-linux-aarch64.tar.gz"
      sha256 "700c0395e061f6c336c1971cb5b92dcdddf3a320fdac60aae4cc118dba3abd06"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.33.0/zeta4g-cli-0.33.0-linux-aarch64.tar.gz"
        sha256 "97ae49dd119340bc9ba8e0644bf735547485dea6f98d86331a6dae69aab76154"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.33.0/zeta4g-mcp-0.33.0-linux-aarch64.tar.gz"
        sha256 "9d11a30f22f653408637e81b061aebe960bdd0495b3f83509fe5911136c8b4d0"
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

      License and third-party notices are installed under:
        #{doc}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zeta4gd --version")
    assert_match version.to_s, shell_output("#{bin}/z4g --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-mcp --version")
  end
end
