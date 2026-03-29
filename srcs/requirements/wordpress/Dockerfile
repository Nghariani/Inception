
FROM debian:bookworm

RUN apt update -y && apt upgrade -y 

RUN	apt-get install -y \
					wget \
					php8.2 \
					php8.2-fpm \
					php8.2-mysql \
					mariadb-client

RUN wget https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz -P /var/www

RUN cd /var/www && tar -xzf wordpress-6.0-fr_FR.tar.gz && rm wordpress-6.0-fr_FR.tar.gz

RUN	chown -R root:root /var/www/wordpress

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

RUN chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp

COPY tools/wordpress_setup.sh /tmp/wordpress_setup.sh

ENTRYPOINT ["bash", "/tmp/wordpress_setup.sh"]

