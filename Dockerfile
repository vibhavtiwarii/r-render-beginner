FROM rocker/r-base:4.5.2

RUN apt-get update && apt-get install -y \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev

RUN R -e "install.packages('plumber', repos='https://cloud.r-project.org')"

WORKDIR /app
COPY api.R run.R /app/

CMD ["Rscript", "run.R"]
