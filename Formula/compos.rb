# Homebrew formula for the svs/homebrew-compos tap. The release workflow
# (.github/workflows/release.yml, job homebrew) fills in the version and
# the checksums from the release and pushes the result to the tap: edit the
# template in the compos repo, never the tap's copy.
class Compos < Formula
  desc "Emacs-style editor on the BEAM, scripted in Scheme"
  homepage "https://github.com/svs/compos"
  version "0.9.36"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-macos_arm"
      sha256 "5d5a85c0497db5266e51dbdf108d269ebb7de3f3cf983f065c12b7162b79edc9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-linux"
      sha256 "b322754f43c1a82525dd1dbf1d1162d58487c387e5690a46d37b4bc3ba8570ee"
    end

    on_arm do
      url "https://github.com/svs/compos/releases/download/v#{version}/compos-#{version}-linux_arm"
      sha256 "79c7bb11ec2f4df5c49b948459b96d60983ce1258d62bcf99b07aa3038bef858"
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
