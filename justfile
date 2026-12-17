# lesliesrussell.github.io task runner. Bare `just` lists recipes.

set shell := ["bash", "-euo", "pipefail", "-c"]

# The chezstro to run; CI points this at a clone (CHEZSTRO=path/to/bin/chezstro)
chezstro := env("CHEZSTRO", "chezstro")

# List available recipes
[default]
[private]
default:
    @just --list --unsorted

# Serve with rebuild-on-save and live reload at http://127.0.0.1:4321
[group('dev')]
dev *args:
    {{ chezstro }} dev . {{ args }}

# Serve the built dist/ as-is
[group('dev')]
preview *args:
    {{ chezstro }} preview . {{ args }}

# Build the site into dist/
[group('build')]
build:
    {{ chezstro }} build .

# Check for broken links, missing anchors and alt text
[group('verify')]
lint:
    {{ chezstro }} check .

# Everything CI runs, in order
[group('verify')]
check: lint build

# Remove build output (keeps the font cache)
[group('clean')]
clean:
    rm -rf dist

# Remove build output and the downloaded font cache
[confirm('Delete the font cache too?')]
[group('clean')]
clean-all: clean
    rm -rf .chezstro-cache
