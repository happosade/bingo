#!/usr/bin/env bash
# Builds europe.pmtiles (zoom 0-10, ~1.5 GB) from the latest Protomaps daily build.
# Needs the pmtiles CLI: https://github.com/protomaps/go-pmtiles/releases
set -uo pipefail

PMTILES="${PMTILES:-pmtiles}"
build=$(curl -fsS https://build-metadata.protomaps.dev/builds.json | grep -o '"key":"[0-9]*\.pmtiles"' | tail -1 | cut -d'"' -f4) || exit 1
printf 'Extracting from %s\n' "$build"
"$PMTILES" extract "https://build.protomaps.com/$build" europe.pmtiles --bbox=-32,30,45,72 --maxzoom=10 --download-threads=8
