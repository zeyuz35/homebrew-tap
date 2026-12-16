class Copt < Formula
  desc "Cardinal Optimizer - mathematical optimization solver"
  homepage "https://github.com/COPT-Public/COPT-Release"
  url "https://pub.shanshu.ai/download/copt/9.0.1/osx64/CardinalOptimizer-9.0.1-universal_mac.tar.gz"
  # version "9.0.1"
  sha256 "eb50e51d786a33ea5f328d6104d84321c385abb4ae2678bf9b7edc8cb889e082"

  depends_on :macos

  def install
    # The tarball extracts directly to the build directory
    # Install all contents to libexec
    prefix_dir = buildpath.children.first

    if prefix_dir.directory?
      # If tarball contains a single directory, install its contents
      libexec.install Dir[prefix_dir/"*"]
    else
      # If tarball extracts files directly, install them
      libexec.install Dir["*"]
    end

    # Create symlinks for binaries to Homebrew's bin directory
    bin.install_symlink Dir[libexec/"bin/*"]

    # Create symlinks for shared libraries to Homebrew's lib directory
    # (copt.jar and the Python modules stay in libexec)
    Dir[libexec/"lib/*.dylib"].each do |lib_file|
      lib.install_symlink lib_file
    end

    # Create symlinks for include files if they exist
    if (libexec/"include").exist?
      Dir[libexec/"include/*"].each do |include_file|
        include.install_symlink include_file
      end
    end
  end

  def caveats
    <<~EOS
      COPT has been installed to:
        #{opt_libexec}

      Environment variables (add to your shell profile):
        export COPT_HOME=#{opt_libexec}
        export COPT_LICENSE_DIR=$HOME/copt
        export DYLD_LIBRARY_PATH=#{opt_lib}:$DYLD_LIBRARY_PATH

      The copt binary is already available in your PATH via Homebrew.

      ⚠️  LICENSE REQUIRED ⚠️
      To use COPT, you must obtain a license:
        1. Apply for a license at: https://www.shanshu.ai/copt
        2. You will receive license.dat and license.key files
        3. Place these files in one of the following locations:
           • $HOME/copt/license.dat and $HOME/copt/license.key (recommended)
           • Set COPT_LICENSE_DIR to a custom directory containing the license files

      For more information, visit:
        https://guide.coap.online/copt/en-doc/index.html
    EOS
  end

  test do
    assert_path_exists bin/"copt_cmd"
  end
end
