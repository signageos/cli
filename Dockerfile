# renovate: datasource=custom.runtime-refresh depName=runtime-refresh
ARG RUNTIME_REFRESH=2026-12-28

FROM node:22-alpine AS runtime
ARG RUNTIME_REFRESH
RUN apk upgrade --no-cache

RUN apk add --no-cache file git

WORKDIR /app

FROM runtime AS dev

# Single RUN: install gcompat (glibc compat for bun), enable corepack (yarn/pnpm),
# install bun with cache in /tmp, then wipe /tmp/* to keep the layer small.
RUN apk add --no-cache gcompat \
	&& corepack enable \
	&& npm install -g --cache /tmp bun \
	&& rm -rf /tmp/*
