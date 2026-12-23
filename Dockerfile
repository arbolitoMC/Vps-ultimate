FROM ubuntu:22.04
LABEL maintainer="Lapio Plays"

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV GOTTY_TAG_VER=v1.0.1

RUN apt-get -y update && \
    apt-get install -y curl && \
    curl -sLk https://github.com/yudai/gotty/releases/download/${GOTTY_TAG_VER}/gotty_linux_amd64.tar.gz \
    | tar xzC /usr/local/bin && \
    apt-get purge --auto-remove -y curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY /lapio-plays.sh /lapio-plays.sh

RUN chmod 744 /lapio-plays.sh

EXPOSE 8080

CMD ["/bin/bash", "/lapio-plays.sh"]

# Mobile keyboard support for GoTTY (touchscreen devices)
# Keep the original installation above; install a newer compatible GoTTY build
# that includes the mobile special-keys bar and touchscreen keyboard support.
ENV GOTTY_MOBILE_KEYS=true

RUN apt-get -y update && \
    apt-get install -y curl ca-certificates && \
    curl -fsSL https://github.com/sorenisanerd/gotty/releases/download/v1.11.0/gotty_v1.11.0_linux_amd64.tar.gz \
    | tar xzC /usr/local/bin && \
    chmod 755 /usr/local/bin/gotty && \
    apt-get purge --auto-remove -y curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

