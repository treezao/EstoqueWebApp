FROM wordpress:6.6.2-php8.2-apache

RUN set -eux; \
	apt-get update; \
	apt-get install -y --no-install-recommends ca-certificates curl unzip; \
	rm -rf /var/lib/apt/lists/*; \
	mkdir -p /tmp/automattic-themes; \
	curl -fsSL https://github.com/Automattic/themes/archive/refs/heads/trunk.tar.gz \
		| tar -xz -C /tmp/automattic-themes --strip-components=1 themes-trunk/balasana themes-trunk/varia; \
	rm -rf /usr/src/wordpress/wp-content/themes/balasana-wpcom /usr/src/wordpress/wp-content/themes/varia-wpcom; \
	mv /tmp/automattic-themes/balasana /usr/src/wordpress/wp-content/themes/balasana-wpcom; \
	mv /tmp/automattic-themes/varia /usr/src/wordpress/wp-content/themes/varia-wpcom; \
	sed -i 's/^Template: varia$/Template: varia-wpcom/' /usr/src/wordpress/wp-content/themes/balasana-wpcom/style.css; \
	rm -rf /tmp/automattic-themes

RUN set -eux; \
	mkdir -p /tmp/wp-plugins; \
	curl -fsSL https://downloads.wordpress.org/plugin/content-control.2.5.0.zip -o /tmp/wp-plugins/content-control.zip; \
	curl -fsSL https://downloads.wordpress.org/plugin/user-menus.1.3.2.zip -o /tmp/wp-plugins/user-menus.zip; \
	unzip -q /tmp/wp-plugins/content-control.zip -d /usr/src/wordpress/wp-content/plugins; \
	unzip -q /tmp/wp-plugins/user-menus.zip -d /usr/src/wordpress/wp-content/plugins; \
	rm -rf /tmp/wp-plugins

COPY wp-content/ /usr/src/wordpress/wp-content/
COPY bibEstoque/ /usr/src/wordpress/bibEstoque/
COPY docker/docker-entrypoint-local.sh /usr/local/bin/docker-entrypoint-local.sh

RUN chmod +x /usr/local/bin/docker-entrypoint-local.sh

ENTRYPOINT ["docker-entrypoint-local.sh"]
CMD ["apache2-foreground"]
