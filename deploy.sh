#!/bin/sh

# Build the site directly into publishDir (see config.toml),
# which is served by the webserver container.

set -e

cd "$(dirname "$0")"

git submodule update --init --recursive

hugo --gc --minify

echo "Deployed to https://blog.bouni.de"
