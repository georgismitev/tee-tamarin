# check=skip=FromPlatformFlagConstDisallowed

FROM --platform=linux/amd64 ubuntu:26.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates \
 	curl \
 	maude \
 	graphviz \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://github.com/tamarin-prover/tamarin-prover/releases/download/1.12.0/tamarin-prover-1.12.0-linux64-ubuntu.tar.gz | tar -xz -C /usr/local/bin \
 && tamarin-prover --version

ENV MAUDE_LIB=/usr/share/maude

WORKDIR /work

EXPOSE 3001

ENTRYPOINT ["tamarin-prover"]