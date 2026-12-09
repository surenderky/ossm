#!/usr/bin/env bash
set -euo pipefail

SOURCE_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

CSB_REPO=git@gitlab.cee.redhat.com:istio/servicemesh-qe/jenkins-csb-declaration.git
CSB_DIR=jenkins-csb-declaration

cd "$SOURCE_ROOT"
if [[ ! -d "$CSB_DIR/.git" ]]; then
    echo "Cloning jenkins-csb-declaration..."
    git clone "$CSB_REPO" "$CSB_DIR"
else
    echo "Updating CSB..."
    cd "$CSB_DIR"
    git stash push -u -m auto-stash || true
    git fetch origin
    git checkout "$(git symbolic-ref --short refs/remotes/origin/HEAD | cut -d/ -f2)"
    git pull --rebase origin "$(git symbolic-ref --short refs/remotes/origin/HEAD | cut -d/ -f2)"
    cd ..
fi
