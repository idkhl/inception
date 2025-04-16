FROM debian:bullseye

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y nginx openssl && apt-get clean

RUN openssl req -x509 -nodes -days 365 \
	-newkey rsa:2048 \
	-keyout /etc/ssl/private/nginx-selfsigned.key \
	-out /etc/ssl/certs/nginx-selfsigned.crt \
	-subj "/C=FR/ST=Paris/L=Paris/O=42/OU=student/CN=localhost"

COPY conf/nginx.conf /etc/nginx/sites-available/default

COPY tools/nginx.sh /nginx.sh

RUN chmod +x /nginx.sh

EXPOSE 443

ENTRYPOINT ["/nginx.sh"]

