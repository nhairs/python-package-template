#!/bin/bash
set -e

### FUNCTIONS
### ============================================================================
function install_pypy {
    local PYTHON_VERSION=$1
    local PYPY_VERSION=$2

    FULLNAME="pypy${PYTHON_VERSION}-v${PYPY_VERSION}-linux64"
    FILENAME="${FULLNAME}.tar.bz2"

    if [ ! -f "${FILENAME}" ]; then
        # not cached - fetch
        echo "Fetching ${FILENAME}"
        wget -q "https://downloads.python.org/pypy/${FILENAME}"
    fi

    echo "Extracting ${FILENAME} to /opt/${FULLNAME}"
    tar xf ${FILENAME} --directory=/opt

    echo "Removing temp file"
    rm -f ${FILENAME}

    echo "sanity check"
    ls /opt

    echo "Linking ${FULLNAME}/bin/pypy${PYTHON_VERSION} to /usr/bin"
    ln -s "/opt/${FULLNAME}/bin/pypy${PYTHON_VERSION}" /usr/bin/

    echo ""
}

### MAIN
### ============================================================================
if [ ! -d /tmp/pypy ]; then
    mkdir /tmp/pypy
fi

cd /tmp/pypy

install_pypy '3.8' '7.3.11'  # no longer updated
install_pypy '3.9' '7.3.16'  # no longer updated
install_pypy '3.10' '7.3.17'
