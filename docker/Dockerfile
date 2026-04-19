FROM ubuntu:22.04

# Avoid prompts from apt
ENV DEBIAN_FRONTEND=noninteractive

# Install essential development tools, glib, and nodejs
RUN apt-get update && apt-get install -y \
    git \
    python3 \
    make \
    g++ \
    libglib2.0-0 \
    ca-certificates \
    curl \
    zip \
    unzip \
    zstd \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && curl -fsSL https://go.dev/dl/go1.22.5.linux-amd64.tar.gz -o go_dist.tar.gz \
    && tar -C /usr/local -xzf go_dist.tar.gz \
    && rm go_dist.tar.gz \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory inside the container
WORKDIR /mnt/hostdir



# Install Claude Code globally
RUN npm install -g @anthropic-ai/claude-code

# Install Ollama
#RUN curl -fsSL https://ollama.com/install.sh | sh
# EXPOSE 11434
# ENV OLLAMA_HOST=host.docker.internal:11434

# Anthropic configuration
ENV ANTHROPIC_BASE_URL=http://host.docker.internal:11434
ENV CLAUDE_CODE_MAX_TOKENS=65536


# Install SDKMAN!
RUN curl -s "https://get.sdkman.io" | bash \
    && echo 'export SDKMAN_DIR="/root/.sdkman"' >> /etc/profile \
    && echo '[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ] && source "$SDKMAN_DIR/bin/sdkman-init.sh"' >> /etc/profile \
    && echo '[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ] && source "$SDKMAN_DIR/bin/sdkman-init.sh"' >> /etc/bash.bashrc \
    && echo 'alias python="python3"' >> /etc/bash.bashrc \
    && echo 'alias claude="claude --model ${OLLAMA_MODEL} -- --verbose"' >> /etc/bash.bashrc

# Ensure SDKMAN! and all tools are available in the shell session
ENV SDKMAN_DIR="/root/.sdkman"
ENV PATH="$SDKMAN_DIR/bin:/usr/local/go/bin:/usr/local/bin:$PATH"

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set the entrypoint to the script
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

# Default command is /bin/bash
CMD ["/bin/bash"]
