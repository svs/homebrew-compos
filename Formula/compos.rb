# Homebrew formula for the svs/homebrew-compos tap. The release workflow
# (.github/workflows/release.yml, job homebrew) fills in the version and
# the checksums from the release and pushes the result to the tap: edit the
# template in the compos repo, never the tap's copy.
class Compos < Formula
  desc "Emacs-style editor on the BEAM, scripted in Scheme"
  homepage "https://github.com/svs/compos"
  version "0.9.40"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-macos_arm"
      sha256 "61d37b7061dd41e2bdb7465609b9514f783d2befad3d52706a36bf3c9915d2bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-linux"
      sha256 "064596a8d3057fee39f0b1daacf0be12eabf7c28572ecc15f0c14066aaa24d26"
    end

    on_arm do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-linux_arm"
      sha256 "9e5f5ade86bd800a3973844c5889818c8f1f3b186b477a762da29450eeb935c4"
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
