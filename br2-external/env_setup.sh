#!/usr/bin/env bash

export PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export BR2_EXTERNAL="$PROJECT_ROOT/br2-external"
export BR2_DL_DIR="$PROJECT_ROOT/dl"
export BUILDROOT_DIR="$PROJECT_ROOT/buildroot"
export BUILDROOT_OUTPUT="$PROJECT_ROOT/output"

function m() {
    make -C "$BUILDROOT_DIR" \
        BR2_EXTERNAL="$BR2_EXTERNAL" \
        BR2_DL_DIR="$BR2_DL_DIR" \
        O="$BUILDROOT_OUTPUT" \
        "$@"
}
