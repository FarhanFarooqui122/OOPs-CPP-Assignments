CXX ?= g++
CXXFLAGS ?= -std=c++17 -Wall -Wextra
BUILD_DIR ?= build

SOURCES := $(wildcard *.cpp)
TARGETS := $(patsubst %.cpp,$(BUILD_DIR)/%,$(SOURCES))

.PHONY: all clean list

all: $(TARGETS)

$(BUILD_DIR)/%: %.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $< -o $@

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

list:
	@printf '%s\n' $(SOURCES)

clean:
	rm -rf $(BUILD_DIR)
