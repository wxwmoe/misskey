#!/bin/bash
set -e

patch --dry-run --silent --batch --forward --fuzz=0 -d src -p1 < patches/streaming_media_hosts.patch
patch --silent --batch --forward --fuzz=0 -d src -p1 < patches/streaming_media_hosts.patch
