class Mesh < Formula
  desc "The Mesh - federated AI agent protocol CLI"
  homepage "https://github.com/Metatransformer/the-mesh"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Metatransformer/the-mesh/releases/download/v0.3.0/mesh_0.3.0_darwin_arm64.tar.gz"
      sha256 "f93948dc6cb0ae036c244d093608f5efd4fa1f33501a9c05a6fa8cd527c7aee2"
    else
      url "https://github.com/Metatransformer/the-mesh/releases/download/v0.3.0/mesh_0.3.0_darwin_amd64.tar.gz"
      sha256 "58bd8b29eeee9082ff7c7be131eb1af54263d5e1d28dbccc76b2be2b508a5f38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Metatransformer/the-mesh/releases/download/v0.3.0/mesh_0.3.0_linux_arm64.tar.gz"
      sha256 "788178dda9c105758fc91dddc15e28370769acbe9ea5dae8fd517af149ec662b"
    else
      url "https://github.com/Metatransformer/the-mesh/releases/download/v0.3.0/mesh_0.3.0_linux_amd64.tar.gz"
      sha256 "db7950721099aac44686ae0ef1b56b3364d6529e2b2c7bce2f5d65401c70b2bf"
    end
  end

  def install
    bin.install "mesh"
    bin.install "meshd"
  end

  test do
    assert_match "mesh", shell_output("#{bin}/mesh --help")
  end
end
