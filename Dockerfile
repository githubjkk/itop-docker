ARG ITOP_VERSION=3.2.1-1-0
FROM debian:12-slim

ARG ITOP_VERSION
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    apache2 \
    curl \
    unzip \
    libapache2-mod-php \
    php \
    php-cli \
    php-common \
    php-curl \
    php-gd \
    php-ldap \
    php-mysql \
    php-soap \
    php-xml \
    php-zip \
    php-mbstring \
    php-intl \
    && rm -rf /var/lib/apt/lists/*

RUN rm -rf /var/www/html/*
WORKDIR /tmp
RUN curl -fsSL -o itop.zip "https://sourceforge.net/projects/itop/files/itop/${ITOP_VERSION}/iTop-${ITOP_VERSION}.zip/download" \
    && unzip itop.zip \
    && found_dir=$(find . -maxdepth 1 -type d -name "web*" | head -n 1) \
    && cp -a "$found_dir"/. /var/www/html/ \
    && rm -rf /tmp/*

RUN a2enmod rewrite && chown -R www-data:www-data /var/www/html
EXPOSE 80
CMD ["apachectl", "-D", "FOREGROUND"]
