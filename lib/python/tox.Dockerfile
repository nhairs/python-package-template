FROM ubuntu:24.04

# We use deadsnakes ppa to install
# https://launchpad.net/~deadsnakes/+archive/ubuntu/ppa

# TZ https://serverfault.com/a/1016972
ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC

RUN --mount=target=/var/lib/apt/lists,type=cache,sharing=locked \
    --mount=target=/var/cache/apt,type=cache,sharing=locked \
    rm -f /etc/apt/apt.conf.d/docker-clean \
    && apt update \
    && apt upgrade --yes \
    && apt install --yes software-properties-common wget python3-pip\
    && add-apt-repository ppa:deadsnakes/ppa \
    && apt update --yes

RUN --mount=target=/var/lib/apt/lists,type=cache,sharing=locked \
    --mount=target=/var/cache/apt,type=cache,sharing=locked \
    apt install --yes \
        python3.8 python3.8-dev python3.8-distutils \
        python3.9 python3.9-dev python3.9-distutils \
        python3.10 python3.10-dev python3.10-distutils \
        python3.11 python3.11-dev python3.11-distutils \
        python3.13 python3.13-dev

# Note: ^^^^
#       python3.12 is skipped because it is included in the base image (24.04)
#       python3.13-disutils is skipped because has been removed as of 3.13

## pypy
ADD lib/python/install_pypy.sh /tmp
RUN --mount=target=/tmp/pypy,type=cache,sharing=locked \
    /tmp/install_pypy.sh


#ARG SOURCE_UID
#ARG SOURCE_GID
#ARG SOURCE_UID_GID

#RUN mkdir -p /code/dist /code/tests \
# && groupadd --gid ${SOURCE_GID} devuser \
# && useradd --uid ${SOURCE_GID} -g devuser --create-home --shell /bin/bash devuser \
# && chown -R ${SOURCE_UID_GID} /code \
# && su - devuser -c "pip install --user --upgrade pip"

USER 1000:1000

RUN pip install --break-system-packages --user --upgrade pip

RUN pip install --break-system-packages --user tox

CMD echo "docker-compose build python-tox complete 🎉"
