UPDATE wp_options
SET option_value = 'http://localhost:8080/WPEstoque'
WHERE option_name IN ('siteurl', 'home');

UPDATE wp_users
SET user_pass = MD5('admin')
WHERE user_login = 'admin';

INSERT INTO wp_users (
	ID,
	user_login,
	user_pass,
	user_nicename,
	user_email,
	user_url,
	user_registered,
	user_activation_key,
	user_status,
	display_name
) VALUES (
	3,
	'user1',
	MD5('user1'),
	'user1',
	'user1@email.com',
	'',
	NOW(),
	'',
	0,
	'user1'
) ON DUPLICATE KEY UPDATE
	user_login = VALUES(user_login),
	user_pass = VALUES(user_pass),
	user_nicename = VALUES(user_nicename),
	user_email = VALUES(user_email),
	display_name = VALUES(display_name);

DELETE FROM wp_usermeta
WHERE user_id = 3
AND meta_key IN (
	'nickname',
	'first_name',
	'last_name',
	'description',
	'rich_editing',
	'syntax_highlighting',
	'comment_shortcuts',
	'admin_color',
	'use_ssl',
	'show_admin_bar_front',
	'locale',
	'wp_capabilities',
	'wp_user_level'
);

INSERT INTO wp_usermeta (user_id, meta_key, meta_value) VALUES
(3, 'nickname', 'user1'),
(3, 'first_name', ''),
(3, 'last_name', ''),
(3, 'description', ''),
(3, 'rich_editing', 'true'),
(3, 'syntax_highlighting', 'true'),
(3, 'comment_shortcuts', 'false'),
(3, 'admin_color', 'fresh'),
(3, 'use_ssl', '0'),
(3, 'show_admin_bar_front', 'false'),
(3, 'locale', ''),
(3, 'wp_capabilities', 'a:1:{s:10:"subscriber";b:1;}'),
(3, 'wp_user_level', '0');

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
