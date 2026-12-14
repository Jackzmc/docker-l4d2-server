FROM git.jackz.me/jackz/srcds-l4d2:latest
# must match :latest
ARG USER="steam" 
ARG SOURCEMOD_MAJOR=1.12.0
ARG SOURCEMOD_BUILD
ARG METAMOD_MAJOR=1.12.0
ARG METAMOD_BUILD=1231

RUN if [ -z "${SOURCEMOD_BUILD}" ]; then echo Missing SOURCEMOD_BUILD; exit 1; fi
RUN if [ -z "${METAMOD_BUILD}" ]; then echo Missing METAMOD_BUILD; exit 1; fi

WORKDIR /server/left4dead2

ENV SOURCEMOD_VERSION=$SOURCEMOD_MAJOR.0.$SOURCEMOD_BUILD
ENV METAMOD_VERSION=$METAMOD_MAJOR.0.$METAMOD_BUILD
ENV METAMOD_URL="https://github.com/alliedmodders/metamod-source/releases/download/${METAMOD_MAJOR}.${METAMOD_BUILD}/mmsource-${METAMOD_MAJOR}-git${METAMOD_BUILD}-linux.tar.gz"
ENV SOURCEMOD_URL="https://github.com/alliedmodders/sourcemod/releases/download/${SOURCEMOD_MAJOR}.${SOURCEMOD_BUILD}/sourcemod-${SOURCEMOD_MAJOR}-git${SOURCEMOD_BUILD}-linux.tar.gz"

# Download metamod
RUN echo METAMOD_URL="$METAMOD_URL"; curl -fsSL -o mm.tar.gz "$METAMOD_URL"
# Download sourcemod
RUN echo SOURCEMOD_URL="$SOURCEMOD_URL"; curl -fsSL -o sm.tar.gz "$SOURCEMOD_URL"

# Extract
RUN tar xfz sm.tar.gz && tar xfz mm.tar.gz

# Cleanup
RUN rm -r *.tar.gz; \
    # we don't need to include this
    rm -r /server/left4dead2/addons/sourcemod/scripting; \
    rm -r /server/left4dead2/addons/sourcemod/data;

EXPOSE 27015/udp

WORKDIR $SERVER_DIR
USER root
COPY --chown="$USER:$USER" sourcemod/docker-entrypoint.sh .
RUN chmod +x docker-entrypoint.sh
USER "$USER"
ENTRYPOINT ["./docker-entrypoint.sh"]
CMD []
