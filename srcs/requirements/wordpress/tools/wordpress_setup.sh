#!/bin/bash

sleep 10

if [ ! -f /var/www/wordpress/wp-config.php ]; then
	wp config create	--allow-root \
						--path='/var/www/wordpress' \
						--dbname="$DB_NAME" \
						--dbuser="$DB_USER" \
						--dbpass="$DB_USER_PASSWORD" \
						--dbhost=mariadb:3306
fi

if !(wp core is-installed --path=/var/www/wordpress --allow-root); then
	wp core install --allow-root \
					--path='/var/www/wordpress' \
					--url="$DOMAIN_NAME" \
					--title="Inception" \
					--admin_user="$WP_ADMIN_NAME" \
					--admin_password="$WP_ADMIN_PASSWORD" \
					--admin_email="$WP_ADMIN_MAIL"
fi

if !(wp user get "$WP_USER_NAME" --path=/var/www/wordpress --allow-root); then
    wp user create "$WP_USER_NAME" "$WP_USER_MAIL"\
		--allow-root \
        --path='/var/www/wordpress' \
        --role=contributor \
        --user_pass="$WP_USER_PASSWORD"
fi

exec /usr/sbin/php-fpm8.2 -F