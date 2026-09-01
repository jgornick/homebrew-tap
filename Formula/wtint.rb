class Wtint < Formula
  desc "Stable color per git worktree, for your terminal, prompt, and editor"
  homepage "https://github.com/jgornick/wtint"
  url "https://github.com/jgornick/wtint/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e04035bc33bc3a40bad2c9b22d412802ab6072d0c946b7c849e2ab9e095b5d9b"
  license "MIT"
  head "https://github.com/jgornick/wtint.git", branch: "main"

  def install
    bin.install "bin/wtint"
    pkgshare.install "share/wtint/palettes"
    pkgshare.install "share/examples"
    prefix.install "wtint.plugin.zsh"
  end

  def caveats
    <<~EOS
      Tint your terminal on every `cd` by loading the zsh plugin:
        source #{opt_prefix}/wtint.plugin.zsh

      Starship and worktrunk snippets:
        #{opt_pkgshare}/examples
    EOS
  end

  test do
    (testpath/"repo").mkpath
    system "git", "-C", testpath/"repo", "init"
    assert_match(/^#[0-9a-f]{6}$/, shell_output("#{bin}/wtint #{testpath}/repo").strip)
  end
end
