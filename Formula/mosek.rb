class Mosek < Formula
  desc "Commercial solver for conic and mixed-integer optimization"
  homepage "https://www.mosek.com/"
  url "https://download.mosek.com/stable/11.2.9/mosektoolsosxaarch64.tar.bz2"
  version "11.2.9"
  sha256 "6513b7c047a3cba1417fe5b2ee72facb0a424ea8fddea50b419d394d3dc872d4"
  license :cannot_represent

  depends_on "python@3.14" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    # Extract and install mosek
    prefix.install Dir["*"]
    system formula_opt_bin("python@3.14")/"python3.14",
      prefix/"11.2/tools/platform/osxaarch64/bin/install.py"

    # Link the executables in the mosek bin directory to homebrew bin directory
    # (scripts, MATLAB files and JARs stay in the mosek tree)
    Dir["#{prefix}/11.2/tools/platform/osxaarch64/bin/*"].each do |file|
      next if File.directory?(file) || !File.executable?(file) || File.extname(file) == ".py"

      bin.install_symlink file => File.basename(file)
    end

    # Link header files to homebrew include directory
    Dir["#{prefix}/11.2/tools/platform/osxaarch64/h/*.h"].each do |header|
      include.install_symlink header => File.basename(header)
    end

    system bin/"mosek", "-v"
  end

  def caveats
    <<~EOS
      This installation uses the Apple Silicon ARM platform identifier: osxaarch64.

      A Mosek license is required. Request one at:
      https://www.mosek.com/products/mosek/

      Place the license file at:
      $HOME/mosek/mosek.lic
    EOS
  end

  test do
    system bin/"mosek", "-v"
  end
end
