FROM docker/sandbox-templates:claude-code

USER root

# ---------------------------------------------------------
# uv (Python package manager) — Serena MCP の依存
# ---------------------------------------------------------
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv
COPY --from=ghcr.io/astral-sh/uv:latest /uvx /usr/local/bin/uvx

# ---------------------------------------------------------
# Playwright MCP + Chromium
# ---------------------------------------------------------
RUN npm install -g @playwright/mcp

ENV PLAYWRIGHT_BROWSERS_PATH=/opt/playwright-browsers
RUN npx playwright install --with-deps chromium \
    && chmod -R a+rx /opt/playwright-browsers

# ---------------------------------------------------------
# Serena MCP を agent ユーザーとして事前インストール
# ---------------------------------------------------------
USER agent
RUN uv tool install git+https://github.com/oraios/serena
