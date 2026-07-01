UPDATE wp_options
SET option_value = 'http://localhost:8080/WPEstoque'
WHERE option_name IN ('siteurl', 'home');

UPDATE wp_users
SET user_pass = MD5('admin')
WHERE user_login = 'admin';

UPDATE wp_options
SET option_value = 'Balasana'
WHERE option_name = 'current_theme';

UPDATE wp_options
SET option_value = 'varia-wpcom'
WHERE option_name = 'template';

UPDATE wp_options
SET option_value = 'balasana-wpcom'
WHERE option_name = 'stylesheet';

UPDATE wp_posts
SET guid = REPLACE(guid, 'http://localhost/WPEstoque', 'http://localhost:8080/WPEstoque');

UPDATE wp_posts
SET guid = REPLACE(guid, 'http://192.168.15.11/WPEstoque', 'http://localhost:8080/WPEstoque');
