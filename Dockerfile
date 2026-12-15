# wallet-api-tools — Vite SPA built from the pnpm monorepo and served by nginx on :8080.
# CI: built + pushed to JFrog by .github/workflows/tools-build.yml and tools-preview.yml.
# Base images come through the JFrog OSS proxy to avoid Docker Hub rate limits.
#
# Every package install goes through JFrog (cybersec requirement). CI passes the ~/.npmrc that
# the jfrog-npm-auth action writes as the build secret `npmrc`; it is mounted only for the
# install steps and never ends up in a layer.
FROM jfrog.ledgerlabs.net/ossproxy-oci-proxy-dockerio/node:26-slim AS build

WORKDIR /app
# Node 26 no longer ships corepack, so install the pnpm version pinned in package.json.
# HUSKY=0: the root "prepare" script installs git hooks and there is no git in the image.
ENV CI=true \
    HUSKY=0
RUN --mount=type=secret,id=npmrc,target=/root/.npmrc \
    npm install -g pnpm@12.14.0

COPY . .
RUN --mount=type=secret,id=npmrc,target=/root/.npmrc \
    pnpm install --frozen-lockfile

# turbo builds the workspace packages the app depends on (core, simulator) first.
RUN pnpm exec turbo run build --filter=@ledgerhq/wallet-api-tools

FROM jfrog.ledgerlabs.net/ossproxy-oci-proxy-dockerio/nginxinc/nginx-unprivileged:1.29-alpine

COPY apps/wallet-api-tools/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/apps/wallet-api-tools/dist /usr/share/nginx/html

USER 101
EXPOSE 8080
