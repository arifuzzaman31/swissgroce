
<?php

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     *
     * @return void
     */
    public function run()
    {
        // $this->call(UsersTableSeeder::class);

        // role seed

        DB::table('roles')->insert([
            'role_name' => 'Super Admin',
        ]);

        //  menu seeding
        DB::insert("INSERT INTO `menus` (`id`, `parent_id`, `name`, `icon`, `menu_url`, `president`, `status`, `created_at`, `updated_at`) VALUES
        (1, 0, 'Administration', 'fa-sitemap', NULL, 1, 0, NULL, NULL),
        (2, 0, 'Product', 'fa-diamond', NULL, 2, 0, NULL, NULL),
        (3, 0, 'Offers & Coupon', 'fa-fire', NULL, 3, 0, NULL, NULL),
        (4, 0, 'Order', 'fa-first-order', NULL, 4, 0, NULL, NULL),
        (5, 0, 'Customer', 'fa-group', 'customer.index', 5, 0, NULL, NULL),
        (6, 0, 'General Setting', 'fa-cog', NULL, 6, 0, NULL, NULL),
        (7, 0, 'Emailing User', 'fa-envelope', 'email.index', 7, 0, NULL, NULL),
        (8, 1, 'Role', NULL, 'role.index', 1, 0, NULL, NULL),
        (9, 1, 'Manage Admin', NULL, 'admin.index', 2, 0, NULL, NULL),
        (10, 2, 'Category', NULL, 'category.index', 1, 0, NULL, NULL),
        (11, 2, 'Brand', NULL, 'brand.index', 3, 0, NULL, NULL),
        (12, 2, 'Sub Category', NULL, 'sub-category.index', 2, 0, NULL, NULL),
        (13, 2, 'Product', NULL, 'product.index', 5, 0, NULL, NULL),
        (14, 3, 'Campaign', NULL, 'offer.index', 1, 0, NULL, NULL),
        (15, 6, 'Currency Setting', NULL, 'currency.index', 1, 0, NULL, NULL),
        (16, 6, 'Pyament Gateway Setting', NULL, 'gateway.index', 2, 0, NULL, NULL),
        (17, 6, 'Social Login Setting', NULL, 'social.index', 3, 0, NULL, NULL),
        (18, 6, 'Shop Setting', NULL, 'shop.index', 4, 0, NULL, NULL),
        (19, 6, 'Page Seting', NULL, 'pages.index', 5, 0, NULL, NULL),
        (20, 6, 'Seo Setting', NULL, 'seo.index', 6, 0, NULL, NULL),
        (21, 6, 'Messenger & Google Analytics', NULL, 'message.analytics', 7, 0, NULL, NULL),
        (22, 6, 'Mail Setting', NULL, 'email-setting.index', 8, 0, NULL, NULL),
        (23, 6, 'Shipping Cost Setting', NULL, 'shipping.index', 2, 0, NULL, NULL),
        (24, 0, 'Report', 'fa-fire', NULL, 9, 0, NULL, NULL),
        (25, 24, 'Stock Report', NULL, 'stock.report', 1, 0, NULL, NULL),
        (26, 24, 'Sales Report', NULL, 'sales.report', 2, 0, NULL, NULL),
        (27, 24, 'Invoice Report', NULL, 'invoice.report', 3, 0, NULL, NULL),
        (28, 6, 'Order Area', NULL, 'order-area.index', 9, 0, NULL, NULL),
        (29, 4, 'All Order', NULL, 'order.index', 1, 0, NULL, NULL),
        (30, 4, 'My Area\'s Order', NULL, 'areawiseorder.index', 2, 0, NULL, NULL),
        (31, 24, 'Account Report', NULL, 'transection.report', 4, 0, NULL, NULL),
        (32, 2, 'Sub Sub Category', NULL, 'sub-sub-category.index', 4, 1, NULL, NULL),
        (33, 6, 'Slider', NULL, 'slider.index', 10, 1, '2020-07-10 09:35:22', '2020-07-10 09:35:23'),
        (34, 2, 'Color', NULL, 'product-color.index', 7, 0, NULL, NULL),
        (35, 2, 'Size', NULL, 'product-size.index', 6, 0, NULL, NULL),
        (36, 3, 'Coupon', NULL, 'coupon.index', 3, 0, NULL, NULL),
        (37, 3, 'Send Coupon', NULL, 'send-coupon.index', 4, 0, NULL, NULL),
        (38, 6, 'Trial', NULL, 'trial.index', 11, 1, NULL, NULL),
        (39, 6, 'Date Slot', NULL, 'slot.index', 12, 1, NULL, NULL)
        ");

        // admin seed
        DB::table('admins')->insert([
            'name'     => 'admin',
            'email'    => 'admin@limmerz.com',
            'avatar'   => 'default_avatar.png',
            'role_id'  => 1,
            'password' => Hash::make('123456'),
        ]);

        // admin menu permission

        DB::insert("INSERT INTO `permissions` (`role_id`, `menu_id`, `created_at`, `updated_at`) VALUES
        (1, 8, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 9, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 1, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 27, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 31, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 26, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 25, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 24, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 7, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 15, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 16, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 17, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 18, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 20, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 28, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 23, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 22, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 21, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 19, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 6, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 5, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 29, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 30, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 4, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 36, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 33, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 14, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 37, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 3, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 32, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 34, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 35, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 13, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 12, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 11, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 10, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 2, '2020-09-09 00:41:47', '2020-09-09 00:41:47'),
        (1, 38, '2020-09-09 00:41:47', '2020-09-09 00:41:47')");

        // facebook page messanger setting

        DB::insert("INSERT INTO `messengers` (`id`, `app_id`, `status`, `created_at`, `updated_at`) VALUES
        (1, '147855768574821', 1, NULL, '2020-08-10 22:21:24')");

        // payment setting

        DB::insert("INSERT INTO `payment_settings` (`id`, `provider`, `client_id`, `client_secret`, `public_key`, `status`, `live_status`, `created_at`, `updated_at`) VALUES
        (1, 'Cash', '', '', 'abc', 1, 1, '2020-04-23 22:45:09', '2020-04-23 22:45:12'),
        (2, 'paypal', 'AXhhMYItOyEdhEUJCF-wFASr9JGyPFd1f38jv32OtDzrxPiKUwBTLV9ewjgJJuZb8C_G7Nh-YXOil-vj', 'EF8JKcIf4YOMKtYTLBPiEx9VPenq6qiv5DNXlpJkDuPlIMUCYi16B08RDuLOY8r1VriMRNG563x_InvS',
        'abc', 1, 0, '2020-04-12 16:20:49', '2020-04-11 09:48:52'),
        (3, 'stripe', 'pk_test_76vAdtoXsSBtYoxrZNCQAFPm007T5F0FL6', 'sk_test_6mdHPx4HzdfgvHl03vQeeKB500lLcs7oAy', 'abc', 1, 0, '2020-04-12 16:20:50', '2020-05-11 03:19:36'),
        (4, 'ssl-commerz', 'limme5e92958f76c27', 'limme5e92958f76c27@ssl', 'abc', 1, 0, '2020-04-12 16:20:45', '2020-05-11 03:19:44'),
        (5, 'Razorpay', 'rzp_test_u9yNniBONQCWfF', '2B5sHo2BbgRt9vnf6vaoSZk2', 'abc', 1, 1, '2020-07-03 18:59:11', '2020-07-03 18:59:12'),
        (6, 'Flutterwave', 'FLWSECK_TEST-e527bac3669759b9dccb8152d72bd638-X', '2B5sHo2BbgRt9vnf6vaoSZk2', 'FLWPUBK_TEST-3796e2f4e0ada89eb3583850b4017924-X', 1, 1, '2020-07-03 18:59:11', '2020-07-03 18:59:12')");

        //  seo settings

        DB::insert("INSERT INTO `seo_settings` (`id`, `title`, `meta_image`, `sitemap_link`, `keyword`, `author`, `description`, `created_at`, `updated_at`) VALUES
        (1, 'Limmerz | Start Your Own Ecommerce Today', '5ed50b0000acd.jpeg', 'sitemap.com', 'Limmex Groce, grocery, ecommerce, home applience, lacommerz, lacommerz, La commerz, La commerz, Limmex ecommerce, Limmex ecommerce, Limmex Automation, Limmex Automation, limmerz', 'Limmex Automation',
        'Limmerz is an ecommerce solution for both grocery and lifestyle based on laravel and vue.js', '2020-02-09 00:05:09', '2020-06-01 08:04:49')");

        //  shipping cost setting

        DB::insert("INSERT INTO `shipping_costs` (`id`, `shipping_amount`, `minimum_order_amount`, `order_amount`, `discount_amount`, `shipping_status`, `discount_status`, `created_at`, `updated_at`) VALUES
       (1, 40, 300, 1500, 20, 1, 1, '2020-04-18 20:48:42', '2020-05-18 06:32:41')");

        //    shop settings

        DB::insert("INSERT INTO `shop_settings` (`id`, `shop_name`, `shop_short_name`, `address`, `footer_text`, `phone`, `email`, `facebook`, `twitter`, `youtube`, `logo_header`, `logo_footer`, `favicon`, `theme_color`, `hot_deal_status`, `slider_status`, `onsale_status`,`sidemenu_status`, `created_at`, `updated_at`) VALUES
      (1, 'Limmerz', NULL, '219 muktobangla complex , Dhaka-1205', '2020 all right reserve by@LimmexAutomation', '01312447767', 'business@limmexbd.com', 'https://facebook.com', 'https://twitter.com', 'https://youtube.com', '5ed50bc056bf0.png', '5ed50bc05fd25.png', '5ed50bc066add.png', '#E3106E', 1, 0, 1,1,'2020-02-10 03:00:06', '2020-07-15 09:40:09')");

        // social login setting

        DB::insert("INSERT INTO `social_creadentials` (`id`, `provider`, `app_id`, `app_secret`, `status`, `live_status`, `created_at`, `updated_at`) VALUES
    (1, 'facebook', '1256802924708629', '793eeb9bc876ec94526243a212fd2f2e', 1, 1, '2020-04-11 16:09:55', '2020-04-24 23:09:28'),
    (2, 'google', '500564591191-vcvu4nodvnca5c7nq6tr21fq2hhb0e11.apps.googleusercontent.com', 'FTiJAbCehKbdVWRIcDHDsG0Z', 1, 1, '2020-04-11 16:09:57', '2020-04-24 23:09:32'),
    (3, 'twitter', 'your_twitter_app_id', 'your_twitter_app_secret', 0, 0, '2020-04-11 16:10:01', '2020-06-01 08:43:41')");

        // Email setting
        DB::insert("INSERT INTO `emails` (`id`, `driver`, `host`, `port`, `username`, `password`, `encryption`, `from_address`, `from_name`, `status`, `created_at`, `updated_at`) VALUES (1, 'smtp', 'mailtrap.io', '587', 'limmexbd@yahooo.com', 'your_password', 'tls', 'noreply@yourgmail.com', 'Fresh', '1', NULL, NULL);");

        //  currency settings

        DB::insert("INSERT INTO `currency` (`id`, `country`, `currency`, `code`, `symbol`, `currency_status`, `status`, `created_at`, `updated_at`) VALUES
    (1, 'Albania', 'Leke', 'ALL', 'Lek', 0, 1, NULL, NULL),
    (2, 'America', 'Dollars', 'USD', '$', 1, 1, NULL, NULL),
    (3, 'Afghanistan', 'Afghanis', 'AFN', 'AFN', 0, 1, NULL, NULL),
    (4, 'Argentina', 'Pesos', 'ARS', '$', 0, 1, NULL, NULL),
    (5, 'Aruba', 'Guilders', 'AWG', 'ƒ', 0, 1, NULL, NULL),
    (6, 'Australia', 'Dollars', 'AUD', '$', 0, 1, NULL, NULL),
    (7, 'Azerbaijan', 'New Manats', 'AZN', 'ман', 0, 1, NULL, NULL),
    (8, 'Bahamas', 'Dollars', 'BSD', '$', 0, 1, NULL, NULL),
    (9, 'Barbados', 'Dollars', 'BBD', '$', 0, 1, NULL, NULL),
    (10, 'Belarus', 'Rubles', 'BYR', 'p.', 0, 1, NULL, NULL),
    (11, 'Belgium', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (12, 'Beliz', 'Dollars', 'BZD', 'BZ$', 0, 1, NULL, NULL),
    (13, 'Bermuda', 'Dollars', 'BMD', '$', 0, 1, NULL, NULL),
    (14, 'Bolivia', 'Bolivianos', 'BOB', 'b', 0, 1, NULL, NULL),
    (15, 'Bosnia and Herzegovina', 'Convertible Marka', 'BAM', 'KM', 0, 1, NULL, NULL),
    (16, 'Botswana', 'Pula', 'BWP', 'P', 0, 1, NULL, NULL),
    (17, 'Bulgaria', 'Leva', 'BGN', 'лв', 0, 1, NULL, NULL),
    (18, 'Brazil', 'Reais', 'BRL', 'R$', 0, 1, NULL, NULL),
    (19, 'Britain (United Kingdom)', 'Pounds', 'GBP', '£', 0, 1, NULL, NULL),
    (20, 'Brunei Darussalam', 'Dollars', 'BND', '$', 0, 1, NULL, NULL),
    (21, 'Cambodia', 'Riels', 'KHR', '៛', 0, 1, NULL, NULL),
    (22, 'Canada', 'Dollars', 'CAD', '$', 0, 1, NULL, NULL),
    (23, 'Cayman Islands', 'Dollars', 'KYD', '$', 0, 1, NULL, NULL),
    (24, 'Chile', 'Pesos', 'CLP', '$', 0, 1, NULL, NULL),
    (25, 'China', 'Yuan Renminbi', 'CNY', '¥', 0, 1, NULL, NULL),
    (26, 'Colombia', 'Pesos', 'COP', '$', 0, 1, NULL, NULL),
    (27, 'Costa Rica', 'Colón', 'CRC', '₡', 0, 1, NULL, NULL),
    (28, 'Croatia', 'Kuna', 'HRK', 'kn', 0, 1, NULL, NULL),
    (29, 'Cuba', 'Pesos', 'CUP', '₱', 0, 1, NULL, NULL),
    (30, 'Cyprus', 'Euro', 'EUR', '€', 0, 1, NULL, '2020-05-12 05:19:27'),
    (31, 'Czech Republic', 'Koruny', 'CZK', 'Kč', 0, 1, NULL, NULL),
    (32, 'Denmark', 'Kroner', 'DKK', 'kr', 0, 1, NULL, NULL),
    (33, 'Dominican Republic', 'Pesos', 'DOP ', 'RD$', 0, 1, NULL, NULL),
    (34, 'East Caribbean', 'Dollars', 'XCD', '$', 0, 1, NULL, NULL),
    (35, 'Egypt', 'Pounds', 'EGP', '£', 0, 1, NULL, NULL),
    (36, 'El Salvador', 'Colones', 'SVC', '$', 0, 1, NULL, NULL),
    (37, 'England (United Kingdom)', 'Pounds', 'GBP', '£', 0, 1, NULL, NULL),
    (38, 'Euro', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (39, 'Falkland Islands', 'Pounds', 'FKP', '£', 0, 1, NULL, NULL),
    (40, 'Fiji', 'Dollars', 'FJD', '$', 0, 1, NULL, NULL),
    (41, 'France', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (42, 'Ghana', 'Cedis', 'GHS', '¢', 0, 1, NULL, NULL),
    (43, 'Gibraltar', 'Pounds', 'GIP', '£', 0, 1, NULL, NULL),
    (44, 'Greece', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (45, 'Guatemala', 'Quetzales', 'GTQ', 'Q', 0, 1, NULL, NULL),
    (46, 'Guernsey', 'Pounds', 'GGP', '£', 0, 1, NULL, NULL),
    (47, 'Guyana', 'Dollars', 'GYD', '$', 0, 1, NULL, NULL),
    (48, 'Holland (Netherlands)', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (49, 'Honduras', 'Lempiras', 'HNL', 'L', 0, 1, NULL, NULL),
    (50, 'Hong Kong', 'Dollars', 'HKD', '$', 0, 1, NULL, NULL),
    (51, 'Hungary', 'Forint', 'HUF', 'Ft', 0, 1, NULL, NULL),
    (52, 'Iceland', 'Kronur', 'ISK', 'kr', 0, 1, NULL, NULL),
    (53, 'India', 'Rupees', 'INR', 'Rp', 0, 1, NULL, NULL),
    (54, 'Indonesia', 'Rupiahs', 'IDR', 'Rp', 0, 1, NULL, NULL),
    (55, 'Iran', 'Rials', 'IRR', '﷼', 0, 1, NULL, NULL),
    (56, 'Ireland', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (57, 'Isle of Man', 'Pounds', 'IMP', '£', 0, 1, NULL, NULL),
    (58, 'Israel', 'New Shekels', 'ILS', '₪', 0, 1, NULL, NULL),
    (59, 'Italy', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (60, 'Jamaica', 'Dollars', 'JMD', 'J$', 0, 1, NULL, NULL),
    (61, 'Japan', 'Yen', 'JPY', '¥', 0, 1, NULL, NULL),
    (62, 'Jersey', 'Pounds', 'JEP', '£', 0, 1, NULL, NULL),
    (63, 'Kazakhstan', 'Tenge', 'KZT', 'лв', 0, 1, NULL, NULL),
    (64, 'Korea (North)', 'Won', 'KPW', '₩', 0, 1, NULL, NULL),
    (65, 'Korea (South)', 'Won', 'KRW', '₩', 0, 1, NULL, NULL),
    (66, 'Kyrgyzstan', 'Soms', 'KGS', 'лв', 0, 1, NULL, NULL),
    (67, 'Laos', 'Kips', 'LAK', '₭', 0, 1, NULL, NULL),
    (68, 'Latvia', 'Lati', 'LVL', 'Ls', 0, 1, NULL, NULL),
    (69, 'Lebanon', 'Pounds', 'LBP', '£', 0, 1, NULL, NULL),
    (70, 'Liberia', 'Dollars', 'LRD', '$', 0, 1, NULL, NULL),
    (71, 'Liechtenstein', 'Switzerland Francs', 'CHF', 'CHF', 0, 1, NULL, NULL),
    (72, 'Lithuania', 'Litai', 'LTL', 'Lt', 0, 1, NULL, NULL),
    (73, 'Luxembourg', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (74, 'Macedonia', 'Denars', 'MKD', 'ден', 0, 1, NULL, NULL),
    (75, 'Malaysia', 'Ringgits', 'MYR', 'RM', 0, 1, NULL, NULL),
    (76, 'Malta', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (77, 'Mauritius', 'Rupees', 'MUR', '₨', 0, 1, NULL, NULL),
    (78, 'Mexico', 'Pesos', 'MXN', '$', 0, 1, NULL, NULL),
    (79, 'Mongolia', 'Tugriks', 'MNT', '₮', 0, 1, NULL, NULL),
    (80, 'Mozambique', 'Meticais', 'MZN', 'MT', 0, 1, NULL, NULL),
    (81, 'Namibia', 'Dollars', 'NAD', '$', 0, 1, NULL, NULL),
    (82, 'Nepal', 'Rupees', 'NPR', '₨', 0, 1, NULL, NULL),
    (83, 'Netherlands Antilles', 'Guilders', 'ANG', 'ƒ', 0, 1, NULL, NULL),
    (84, 'Netherlands', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (85, 'New Zealand', 'Dollars', 'NZD', '$', 0, 1, NULL, NULL),
    (86, 'Nicaragua', 'Cordobas', 'NIO', 'C$', 0, 1, NULL, NULL),
    (87, 'Nigeria', 'Nairas', 'NGN', '₦', 0, 1, NULL, NULL),
    (88, 'North Korea', 'Won', 'KPW', '₩', 0, 1, NULL, NULL),
    (89, 'Norway', 'Krone', 'NOK', 'kr', 0, 1, NULL, NULL),
    (90, 'Oman', 'Rials', 'OMR', '﷼', 0, 1, NULL, NULL),
    (91, 'Pakistan', 'Rupees', 'PKR', '₨', 0, 1, NULL, NULL),
    (92, 'Panama', 'Balboa', 'PAB', 'B/.', 0, 1, NULL, NULL),
    (93, 'Paraguay', 'Guarani', 'PYG', 'Gs', 0, 1, NULL, NULL),
    (94, 'Peru', 'Nuevos Soles', 'PEN', 'S/.', 0, 1, NULL, NULL),
    (95, 'Philippines', 'Pesos', 'PHP', 'Php', 0, 1, NULL, NULL),
    (96, 'Poland', 'Zlotych', 'PLN', 'zł', 0, 1, NULL, NULL),
    (97, 'Qatar', 'Rials', 'QAR', '﷼', 0, 1, NULL, NULL),
    (98, 'Romania', 'New Lei', 'RON', 'lei', 0, 1, NULL, NULL),
    (99, 'Russia', 'Rubles', 'RUB', 'руб', 0, 1, NULL, NULL),
    (100, 'Saint Helena', 'Pounds', 'SHP', '£', 0, 1, NULL, NULL),
    (101, 'Saudi Arabia', 'Riyals', 'SAR', '﷼', 0, 1, NULL, NULL),
    (102, 'Serbia', 'Dinars', 'RSD', 'Дин.', 0, 1, NULL, NULL),
    (103, 'Seychelles', 'Rupees', 'SCR', '₨', 0, 1, NULL, NULL),
    (104, 'Singapore', 'Dollars', 'SGD', '$', 0, 1, NULL, NULL),
    (105, 'Slovenia', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
    (106, 'Solomon Islands', 'Dollars', 'SBD', '$', 0, 1, NULL, NULL),
    (107, 'Somalia', 'Shillings', 'SOS', 'S', 0, 1, NULL, NULL),
    (108, 'South Africa', 'Rand', 'ZAR', 'R', 0, 1, NULL, NULL),
    (109, 'South Korea', 'Won', 'KRW', '₩', 0, 1, NULL, NULL),
    (110, 'Spain', 'Euro', 'EUR', '€', 0, 1, NULL, '2020-02-09 00:13:59'),
    (111, 'Sri Lanka', 'Rupees', 'LKR', '₨', 0, 1, NULL, '2020-02-03 02:18:58'),
    (112, 'Sweden', 'Kronor', 'SEK', 'kr', 0, 1, NULL, NULL),
    (113, 'Switzerland', 'Francs', 'CHF', 'CHF', 0, 1, NULL, '2020-02-03 04:35:58'),
    (114, 'Suriname', 'Dollars', 'SRD', '$', 0, 1, NULL, NULL),
    (115, 'Syria', 'Pounds', 'SYP', '£', 0, 1, NULL, NULL),
    (116, 'Taiwan', 'New Dollars', 'TWD', 'NT$', 0, 1, NULL, NULL),
    (117, 'Thailand', 'Baht', 'THB', '฿', 0, 1, NULL, NULL),
    (118, 'Trinidad and Tobago', 'Dollars', 'TTD', 'TT$', 0, 1, NULL, NULL),
    (119, 'Turkey', 'Lira', 'TRY', 'TL', 0, 1, NULL, NULL),
    (120, 'Turkey', 'Liras', 'TRL', '£', 0, 1, NULL, NULL),
    (121, 'Tuvalu', 'Dollars', 'TVD', '$', 0, 1, NULL, NULL),
    (122, 'Ukraine', 'Hryvnia', 'UAH', '₴', 0, 1, NULL, NULL),
    (123, 'United Kingdom', 'Pounds', 'GBP', '£', 0, 1, NULL, NULL),
    (124, 'United States of America', 'Dollars', 'USD', '$', 1, 1, NULL, '2020-05-12 15:55:30'),
    (125, 'Uruguay', 'Pesos', 'UYU', 'u', 0, 1, NULL, '2020-02-03 01:20:55'),
    (126, 'Uzbekistan', 'Sums', 'UZS', 'лв', 0, 1, NULL, NULL),
    (127, 'Vatican City', 'Euro', 'EUR', '€', 0, 1, NULL, '2020-02-03 23:44:40'),
    (128, 'Venezuela', 'Bolivares Fuertes', 'VEF', 'Bs', 0, 1, NULL, '2020-02-03 02:18:46'),
    (129, 'Vietnam', 'Dong', 'VND', '₫', 0, 1, NULL, '2020-02-09 00:14:06'),
    (130, 'Yemen', 'Rials', 'YER', '﷼', 0, 1, NULL, NULL),
    (131, 'Zimbabwe', 'Zimbabwe Dollars', 'ZWD', 'Z$', 0, 1, NULL, '2020-02-03 01:20:40'),
    (133, 'Bangladesh', 'bangladeshi taka', 'BDT', '৳', 0, 1, '2020-02-03 00:38:33', '2020-05-12 15:55:30')");

        // insert trial setting
        DB::table('trials')->insert([
            'product_in_cart'       => 1,
            'max_trial_item'        => 1,
            'trial_charge_per_item' => 0,
            'status'                => 0,
        ]);

        // insert default date_slot  setting
        DB::insert("INSERT INTO `delivery_slot_settings`
        (`id`, `date_interval`, `date_end`, `status`, `created_at`, `updated_at`)
         VALUES (NULL, '0', '8', '1', NULL, NULL)");

        //  google analytics seeder

        DB::insert("INSERT INTO `google_analytics` (`id`, `app_id`, `status`, `created_at`, `updated_at`) VALUES (NULL, 'UA-1214234234', '0', NULL, NULL)");

    }
}
