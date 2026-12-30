class Phylax < Formula
  desc "Credible Layer CLI"
  homepage "https://github.com/phylaxsystems/pcl"
  version "3.0.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/phylaxsystems/pcl/releases/download/#{version}/pcl-#{version}-macos-arm64.tar.gz"
    sha256 "51e180d3e6d62d454afb62e476c5590928ac0b2b689b5737d2205b5a2f2ff2bf"
  end

  on_linux do
    on_intel do
      url "https://github.com/phylaxsystems/pcl/releases/download/#{version}/pcl-#{version}-linux-x86_64.tar.gz"
      sha256 "59f6ed07474b6ec734f91e491facceac25ea06ba2ad8d0f6657edb57fdde7941"
    end

    on_arm do
      url "https://github.com/phylaxsystems/pcl/releases/download/#{version}/pcl-#{version}-linux-arm64.tar.gz"
      sha256 "159b03b4f926904f6eec9b1fcdeb1439cfc5e1ad81cd8324e7d72d9fbf05a05a"
    end
  end

  def install
    bin.install "pcl"
  end

  test do
    assert_match "pcl #{version}", shell_output("#{bin}/pcl --version")
  end
end
