FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive \
    HOME=/home/tunnel

# socat relays the tunnel's port to Azurite; curl downloads the tool.
RUN apt-get update \
        && apt-get install -y --no-install-recommends ca-certificates curl socat libicu72 \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --home-dir /home/tunnel --uid 1000 tunnel

# Microsoft's Linux download of the dev tunnel CLI.
RUN curl -fsSL -o /usr/local/bin/devtunnel https://aka.ms/TunnelsCliDownload/linux-x64 \
    && chmod +x /usr/local/bin/devtunnel

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# The tool keeps its settings in /DevTunnels at the filesystem root. Point that at
# the home folder, so the single volume on /home/tunnel keeps it between restarts.
RUN mkdir -p /home/tunnel/DevTunnels \
    && ln -s /home/tunnel/DevTunnels /DevTunnels \
    && chown -R tunnel:tunnel /home/tunnel

USER tunnel

# Run the check as the user that will run the tool, so a missing library or a
# folder it can't write to fails the build, not the first start.
RUN devtunnel --version

ENTRYPOINT ["/entrypoint.sh"]