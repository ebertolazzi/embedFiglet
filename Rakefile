require 'fileutils'
require 'rbconfig'
require 'rake'

class String
  def green  = "\e[32m#{self}\e[0m"
  def yellow = "\e[33m#{self}\e[0m"
  def red    = "\e[31m#{self}\e[0m"
end

ROOT      = File.expand_path(__dir__)
BUILD_DIR = File.join(ROOT, 'build')
BUILD_TYPE = ENV.fetch('BUILD_TYPE', 'Release')
GENERATOR  = ENV.fetch('CMAKE_GENERATOR', 'Ninja')
PARALLEL   = ENV['JOBS'] ? "--parallel #{ENV['JOBS']}" : '--parallel'

# MSYSTEM is exported by every MSYS2 shell and is the only reliable way to
# tell a MinGW environment from a plain POSIX one: the ruby shipped in the
# MSYS subsystem reports its platform as "linux"/"cygwin" even when it drives
# a UCRT64 / MINGW64 toolchain, which made this build announce itself as Linux
# and pick the Linux library suffixes. MSYSTEM=MSYS is the POSIX shell and is
# deliberately NOT treated as MinGW.
PINS_MINGW_ENVS = %w(UCRT64 MINGW64 MINGW32 CLANG64 CLANG32 CLANGARM64)
PINS_IS_MINGW   = PINS_MINGW_ENVS.include?(ENV['MSYSTEM'].to_s.upcase)

HOST_OS = RbConfig::CONFIG['host_os']
PLATFORM = if PINS_IS_MINGW then 'windows'
           else
             case HOST_OS
             when /darwin/i      then 'osx'
             when /mingw|mswin/i then 'windows'
             when /linux/i       then 'linux'
             else HOST_OS
             end
           end

def bool_env(name, default)
  value = ENV[name]
  return default if value.nil? || value.empty?
  %w[1 true yes on].include?(value.downcase)
end

def cmake_bool(value)
  value ? 'ON' : 'OFF'
end

def configure_args(enable_tests:)
  shared = bool_env('BUILD_SHARED', false)
  install_local = bool_env('UTILS_INSTALL_LOCAL', true)

  [
    '-S', ROOT,
    '-B', BUILD_DIR,
    '-G', GENERATOR,
    "-DCMAKE_BUILD_TYPE=#{BUILD_TYPE}",
    "-DCMAKE_INSTALL_PREFIX=#{File.join(ROOT, 'lib')}",
    '-DCMAKE_INSTALL_LIBDIR=lib',
    '-DCMAKE_INSTALL_INCLUDEDIR=include',
    '-DCMAKE_INSTALL_BINDIR=bin',
    "-DUTILS_BUILD_SHARED:BOOL=#{cmake_bool(shared)}",
    "-DUTILS_INSTALL_LOCAL:BOOL=#{cmake_bool(install_local)}",
    "-DUTILS_ENABLE_TESTS:BOOL=#{cmake_bool(enable_tests)}",
    "-DBUILD_EXECUTABLE:BOOL=#{cmake_bool(enable_tests)}"
  ]
end

def configure(enable_tests:)
  FileUtils.mkdir_p BUILD_DIR
  puts "Configurazione CMake in #{BUILD_DIR} per #{PLATFORM}...".yellow
  sh 'cmake', *configure_args(enable_tests: enable_tests)
end

def build_target(target)
  sh 'cmake', '--build', BUILD_DIR, '--config', BUILD_TYPE, '--target', target, PARALLEL
end

def run_ctest
  sh 'ctest', '--test-dir', BUILD_DIR, '--build-config', BUILD_TYPE, '--output-on-failure'
end

desc 'Configure, compile and install only the library'
task :build do
  configure(enable_tests: false)
  puts 'Compilazione e installazione della sola libreria...'.yellow
  build_target('install')
end

desc 'Configure, compile tests and run them'
task :run do
  configure(enable_tests: true)
  puts 'Compilazione dei test...'.yellow
  build_target('embedFiglet_all_tests')
  puts 'Esecuzione dei test...'.yellow
  run_ctest
end

desc 'Remove build and generated artifacts'
task :clean do
  FileUtils.rm_rf BUILD_DIR
  FileUtils.rm_rf File.join(ROOT, 'lib')
  FileUtils.rm_rf File.join(ROOT, 'bin')
end

desc 'Create CPack packages from the existing build directory'
task :cpack do
  Dir.chdir(BUILD_DIR) do
    puts 'run CPACK for embedFiglet'.yellow
    sh 'cpack', '-C', BUILD_TYPE
  end
end

# ----------------------------------------------------------------------------
# Documentation (doc_generate/: Doxygen -> doxysphinx -> Sphinx, see
# doc_generate/README-DOC.md). The tools come from the conda environment
# `doxygen-doc` (doc_generate/doxygen-doc-env.yml); DOC_CONDA_ENV overrides its
# name. If doxysphinx is already on PATH (environment active) it is used
# directly.
# ----------------------------------------------------------------------------
DOC_DIR       = File.join(ROOT, 'doc_generate')
DOC_BUILD_DIR = File.join(DOC_DIR, 'build')
DOC_HTML_DIR  = File.join(DOC_BUILD_DIR, 'html')
DOC_SITE_DIR  = File.join(ROOT, 'docs')

def tool_on_path?(name)
  ENV.fetch('PATH', '').split(File::PATH_SEPARATOR).any? do |dir|
    exe = File.join(dir, name)
    File.file?(exe) && File.executable?(exe)
  end
end

def doc_make_command
  make = ['make', 'html', "BUILD_DIR=#{DOC_BUILD_DIR}"]
  return make if tool_on_path?('doxysphinx')

  conda = ENV['CONDA_EXE']
  conda = 'conda' if conda.nil? || conda.empty?
  env   = ENV.fetch('DOC_CONDA_ENV', 'doxygen-doc')
  [conda, 'run', '--no-capture-output', '-n', env, *make]
end

def doc_warning_count(log)
  return 0 unless File.exist?(log)

  File.readlines(log).count { |l| l.include?('warning:') }
end

desc 'build the documentation (Doxygen + doxysphinx + Sphinx) in doc_generate/build/html'
task :doc do
  abort 'doxygen not found: install it (e.g. brew install doxygen) and retry'.red unless tool_on_path?('doxygen')
  Dir.chdir(DOC_DIR) { sh(*doc_make_command) }
  index = File.join(DOC_HTML_DIR, 'index.html')
  abort "Sphinx produced no #{index}".red unless File.exist?(index)
  n = doc_warning_count(File.join(DOC_DIR, 'doxygen_warnings.log'))
  puts "doxygen_warnings.log: #{n} warning(s)".send(n.zero? ? :green : :yellow)
  puts "Documentation: #{index}".green
end

desc 'build the documentation and copy it into docs/ (published web pages)'
task doc_install: :doc do
  FileUtils.mkdir_p(DOC_SITE_DIR)
  # replace the old site, keeping .nojekyll (needed by GitHub Pages)
  Dir.children(DOC_SITE_DIR).each do |entry|
    next if entry == '.nojekyll'

    FileUtils.rm_rf(File.join(DOC_SITE_DIR, entry))
  end
  FileUtils.cp_r(File.join(DOC_HTML_DIR, '.'), DOC_SITE_DIR)
  FileUtils.touch(File.join(DOC_SITE_DIR, '.nojekyll'))
  puts "Documentation updated in #{DOC_SITE_DIR}".green
end

desc 'remove the generated documentation in doc_generate/ (docs/ is left alone)'
task :doc_clean do
  %w[build doxygen].each { |d| FileUtils.rm_rf(File.join(DOC_DIR, d)) }
end

task :build_osx   => :build
task :build_linux => :build
task :build_mingw => :build
task :build_win   => :build

task :clean_osx   => :clean
task :clean_linux => :clean
task :clean_mingw => :clean
task :clean_win   => :clean

task :default => :build
