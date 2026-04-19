#!/bin/bash

docker run --name jira-mcp-server \
  --rm \
  -p 9000:9000 \
  --env-file ./mcp/jira/.env \
  -v /Users/kishorenegi/temp:/tmp \
  ghcr.io/sooperset/mcp-atlassian:0.11.12 \
  --transport sse \
  --port 9000 -v
