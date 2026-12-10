# SPDX-FileCopyrightText: © 2026 Nfrastack <code@nfrastack.com>
#
# SPDX-License-Identifier: MIT

ARG BASE_IMAGE

FROM ${BASE_IMAGE}

LABEL \
        org.opencontainers.image.title="Laravel" \
        org.opencontainers.image.description="Containerized base image with Nginx, PHP-FPM to run Laravel applications" \
        org.opencontainers.image.url="https://hub.docker.com/r/nfrastack/laravel" \
        org.opencontainers.image.documentation="https://github.com/nfrastack/container-laravel/blob/main/README.md" \
        org.opencontainers.image.source="https://github.com/nfrastack/container-laravel.git" \
        org.opencontainers.image.authors="Nfrastack <code@nfrastack.com>" \
        org.opencontainers.image.vendor="Nfrastack <https://www.nfrastack.com>" \
        org.opencontainers.image.licenses="MIT"

COPY CHANGELOG.md LICENSE README.md build-rules /usr/src/container/

ARG GIT_SHA

ENV \
    IMAGE_NAME=nfrastack/laravel \
    IMAGE_REPO_URL=https://github.com/nfrastack/container-laravel

RUN echo "" && \
    set -a && \
    eval "$(nfx info)" && \
    BUILD_ENV=" \
                container/CONTAINER_ENABLE_SCHEDULING=TRUE \
            " \
            && \
    nfx build log image && \
    BUILD_ENV=" \
                10-nginx/NGINX_SITE_ENABLED=laravel \
                10-nginx/NGINX_WEBROOT_SUFFIX=/public \
                10-nginx/NGINX_INDEX_FILE=index.php \
                10-nginx/NGINX_ENABLE_DENY_HIDDEN_FILES=TRUE \
                10-nginx/NGINX_ENABLE_EXPLOIT_PROTECTION=TRUE \
                20-php-fpm/PHP_CREATE_SAMPLE_PHP=FALSE \
                20-php-fpm/PHP_MODULE_ENABLE_LDAP=TRUE \
              " \
              && \
    nfx build log image && \
    LARAVEL_BUILD_DEPS_DEBIAN=" \
                              " \
                              && \
    LARAVEL_RUN_DEPS_DEBIAN=" \
                                jpegoptim \
                                optipng \
                                pngquant \
                            " \
                            && \
    LARAVEL_BUILD_DEPS_ALPINE=" \
                              " \
                              && \
    LARAVEL_RUN_DEPS_ALPINE=" \
                                jpegoptim \
                                sed \
                                optipng \
                                pngquant \
                            " \
                            && \


    nfx package update && \
    nfx package upgrade && \
    nfx package install \
                        LARAVEL_BUILD_DEPS \
                        LARAVEL_RUN_DEPS \
                        && \
    php-ext install core && \
    nfx package build node nodepkg && \
    \
    nfx package cleanup && \
    nfx build sbom snapshot

COPY rootfs/ /

