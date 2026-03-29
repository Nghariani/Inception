FROM debian:bookworm

RUN apt-get update -y && apt-get upgrade -y 

RUN apt-get install -y \
					nginx \
					openssl

RUN mkdir -p /etc/nginx/ssl

RUN openssl req -x509 -nodes \
	 -out /etc/nginx/ssl/inception.crt \
	 -keyout /etc/nginx/ssl/inception.key \
	 -subj "/C=BE/ST=Brussels/L=Brussels/O=42/OU=42/CN=ngharian.42.fr/UID=ngharian"

RUN mkdir -p /var/run/nginx

COPY conf/nginx.conf /etc/nginx/conf.d/nginx.conf

RUN chmod 755 /var/www/html && chown -R www-data:www-data /var/www/html

ENTRYPOINT [ "nginx", "-g", "daemon off;" ]