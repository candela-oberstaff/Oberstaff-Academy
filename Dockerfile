FROM wordpress:6.4-php8.1-apache

# Ajustes php para uploads grandes
COPY uploads.ini /usr/local/etc/php/conf.d/uploads.ini

# Opcional: instalar wp-cli si quieres usarlo en build / post-deploy
RUN apt-get update && apt-get install -y less unzip wget && \
    curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp

# Permisos al iniciar (post-deploy también recomiendan hacerlo)
RUN chown -R www-data:www-data /var/www/html
