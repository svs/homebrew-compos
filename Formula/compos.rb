# Homebrew formula for the svs/homebrew-compos tap. The release workflow
# (.github/workflows/release.yml, job homebrew) fills in the version and
# the checksums from the release and pushes the result to the tap: edit the
# template in the compos repo, never the tap's copy.
class Compos < Formula
  desc "Emacs-style editor on the BEAM, scripted in Scheme"
  homepage "https://github.com/svs/compos"
  version "0.9.37"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-macos_arm"
      sha256 "a06c937be638791392b392c12c447b8f764644b07075ba6ef5610c3a5a28ea59"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-linux"
      sha256 "f75b1029a09a1f93fc070174db819ccd641b5fdfab50bce0f10b13ead7b13819"
    end

    on_arm do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-linux_arm"
      sha256 "bc86a3b2f3c6f3da85f541d71f559e4cf939ba35dcceb4b95ab0872eceaa791e"
    end
  end

  def install
    bin.install Dir["compos-*"].first => "compos"
  end

  def caveats
    <<~EOS
      compos is a daemon. Start it through your login shell, so its agents
      see your full PATH, then open http://localhost:4004:

        mkdir -p ~/.local/state/compos
        nohup "${SHELL:-/bin/zsh}" -lc 'exec compos' >> ~/.local/state/compos/daemon.log 2>&1 </dev/null &

      compos takes no flags: `compos --version` starts the daemon too.
      The rest of setup: https://github.com/svs/compos/blob/main/SETUP.md
    EOS
  end

  test do
    assert_predicate bin/"compos", :executable?
  end
end
