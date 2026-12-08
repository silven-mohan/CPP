# Build every example that is meant to compile into bin/.
# ErrWar.cpp is left out on purpose: it contains a compile error to demonstrate.
#
#   make          build all programs into bin/
#   make clean    remove bin/

CXX      = g++
CXXFLAGS = -std=c++20 -Wall -Wextra

PROGRAMS = HelloWorld PersonalData addFunc streams versioncheck
BINARIES = $(addprefix bin/, $(PROGRAMS))

all: $(BINARIES)

bin/%: %.cpp
	mkdir -p bin
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -rf bin

.PHONY: all clean
