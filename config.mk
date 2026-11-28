# Command-line variables (make FOO=bar)
# still override anything set here.

# Toolchain. Use '=' not '?=': make predefines CC=cc, so '?=' is a no-op.
CC = gcc
AR = ar

# Feature toggles (these are already ?= in the Makefile)
ENABLE_STACK_PROTECTOR = 1
ENABLE_RECORDING       = 0
ENABLE_RNGD            = 0
INTERNAL_TIMER	       = OFF
BUILD_SHARED_LIBS	   = OFF	# Build a shared library instead of a static one
STACK_PROTECTOR	       = ON	    # Compile with the stack protector enabled
#AARCH64_NSTIME_REGISTER	unset	Name of the register jent_get_nstime() should read on AArch64
ENABLE_SANITIZERS	   = OFF	# Address and undefined behavior sanitizers (development only)
ENABLE_THREAD_SANITIZER	= OFF	# Thread sanitizer, which unit-concurrency is written for (development only; see tests/README.md)
ENABLE_COVERAGE	        = OFF	# Instrument for code coverage and add the coverage target (development only)
ENABLE_FUZZING	        = OFF	# Instrument for libFuzzer and build the coverage-guided harness under tests/fuzz (Clang only, development)
MOCK_TIMER	            = OFF	# Let the test programs that compile the library sources in replace the time source with a callback (jent_set_mock_timer(), declared in the internal arch/jitterentropy-arch-timer.h and not exported). An installed library offers a consumer nothing to call; jent_status() reports the build. Testing only - such a build produces no entropy of its own
ENABLE_TOOLS	        = ON	# Build and install the recording and validation tools, which live under tests/
ENABLE_RECORDING	    = OFF	# Also build and install libjitterentropy-record, shared or static as the library: the raw noise recording of jitterentropy-record.h, for recording where no tool can run (see tests/raw-entropy/recording_library/README.md). It exports nothing else and links beside libjitterentropy; not for production
ENABLE_RNGD	            = OFF	# Also build and install jitterentropy-rngd, the daemon feeding the Jitter RNG into the Linux /dev/random, with its systemd unit (Linux only, see rngd/README.md)
BUILD_TESTING	        = ON	# Build the test programs and register the CTest suite
# Install layout
PREFIX = /home/david/workspace/cluster
LIBDIR = lib64
