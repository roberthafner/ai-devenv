#!/bin/bash

# Define colors
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m' # No Color

echo -e "${MAGENTA}==========================================================================${NC}"
echo -e "                ${CYAN}AI Development Environment${NC}                       "
echo -e "${MAGENTA}==========================================================================${NC}"
echo ""
echo -e "${GREEN}Available Agentic AI Command Line Interfaces:${NC}"
echo -e "  ${YELLOW}claude -- --yolo${NC}    Launch Claude Code with YOLO mode enabled"
echo -e "  ${YELLOW}copilot --yolo${NC}    Launch Copilot CLI with YOLO mode enabled"
echo ""
echo -e "${MAGENTA}==========================================================================${NC}"
echo ""

# Execute the command passed to the script, or default to /bin/bash
exec "$@"
