.RECIPEPREFIX := >
SHELL := /bin/bash
.SHELLFLAGS := -o pipefail -c

CC := gcc
CFLAGS := -Wall -Wextra -std=c11 -g -O0 --coverage
UNITY_DIR ?= unity/src
GCOVR ?= PYTHONNOUSERSITE=1 /usr/bin/python3 -m gcovr
TARGET := build/test_admissibilite

SOURCES := src/admissibilite.c tests/test_admissibilite.c
HEADERS := src/admissibilite.h $(UNITY_DIR)/unity.h \
           $(UNITY_DIR)/unity_internals.h

.PHONY: all test coverage ci clean

all: ci

$(TARGET): $(SOURCES) $(HEADERS) $(UNITY_DIR)/unity.c
>mkdir -p build
>$(CC) $(CFLAGS) -Isrc -I$(UNITY_DIR) \
>    $(SOURCES) $(UNITY_DIR)/unity.c -o $(TARGET)

test: $(TARGET)
>mkdir -p reports/automatique
>./$(TARGET) 2>&1 | tee reports/automatique/unity.txt

coverage:
>mkdir -p reports/automatique
>$(GCOVR) \
>    --root . --filter 'src/.*[.]c' \
>    --html --html-details \
>    -o reports/automatique/coverage.html \
>    --print-summary 2>&1 | tee reports/automatique/coverage_summary.txt

ci:
>$(MAKE) clean
>@set +e; \
>$(MAKE) test; test_status=$$?; \
>$(MAKE) coverage; coverage_status=$$?; \
>if [ "$$test_status" -ne 0 ]; then exit "$$test_status"; fi; \
>exit "$$coverage_status"

clean:
>rm -rf build
