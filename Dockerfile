FROM debian:stable-slim
ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update
RUN apt-get upgrade -y
RUN apt-get install -y --no-install-recommends cups-ipp-utils
RUN apt-get install -y --no-install-recommends cups-client
RUN apt-get install -y --no-install-recommends cups
RUN apt-get install -y --no-install-recommends cups-filters
RUN apt-get install -y --no-install-recommends ghostscript
RUN apt-get install -y --no-install-recommends poppler-utils
RUN apt-get install -y --no-install-recommends qpdf
RUN apt-get clean
RUN rm -rf /var/lib/apt/lists/*
