-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 20, 2025 at 02:02 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `users`
--

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int(11) NOT NULL,
  `restaurant_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(555) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `restaurant_id`, `name`, `description`, `price`, `image_url`, `category`, `is_available`) VALUES
(1, 11, 'Zaatar Manakeesh', 'Freshly baked with thyme and olive oil', 5.00, 'https://th.bing.com/th/id/R.6a0cfd381e58e17456191431268daf45?rik=LkgNaBZp92dxQg&riu=http%3a%2f%2fmission-food.com%2fwp-content%2fuploads%2f2012%2f08%2fThyme-Olive-Oil-Bread-282529.jpg&ehk=P9Lbzq9zXkJc9tgySOtM9wM%2ffXDCtCj5tMEZCeWgp6o%3d&risl=&pid=ImgRaw&r', 'Breakfast', 1),
(2, 11, 'Cheese Manakeesh', 'Melted cheese on fresh dough', 6.00, 'https://tse3.mm.bing.net/th/id/OIP.lvjYHrT_kh4Wsb7wkspX_gHaFj?rs=1&pid=ImgDetMain&o=7&rm=3', 'Breakfast', 1),
(3, 9, 'Chicken Taco', 'Spicy grilled chicken taco', 12.00, 'https://recipes.net/wp-content/uploads/2023/05/del-tacos-spicy-grilled-chicken-burritos_6a49d3202d75f8fee9c79d935a8d99bb.jpeg', 'Main', 1),
(4, 9, 'Beef Burrito', 'Beef, rice, beans wrapped in tortilla', 15.00, 'https://tse2.mm.bing.net/th/id/OIP.uRpFm0NLqNaPOPbZ3npMLwHaKu?rs=1&pid=ImgDetMain&o=7&rm=3', 'Main', 1),
(5, 10, 'Beef Burger', 'Juicy grilled burger with cheese', 18.00, 'https://th.bing.com/th/id/OIP.OvLU3z2b6vcj7AQ3fNm4wAHaE8?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', 'Main', 1),
(6, 10, 'Fries', 'Golden crispy fries', 6.00, 'https://www.seriouseats.com/thmb/_BkW9V2wK3Zed-zQAETkRSJS8ac=/1500x1125/filters:fill(auto,1)/__opt__aboutcom__coeus__resources__content_migration__serious_eats__seriouseats.com__2018__04__20180309-french-fries-vicky-wasik-15-5a9844742c2446c7a7be9fbd41b6e27d.jpg', 'Sides', 1),
(9, 12, 'Strawberry Cake', 'Soft cake with fresh strawberries', 14.00, 'https://tse4.mm.bing.net/th/id/OIP.H1sjh5aY11GQGJDgJNFJAgHaLG?rs=1&pid=ImgDetMain&o=7&rm=3', 'Dessert', 1),
(10, 12, 'Ice Cream', 'Vanilla ice cream scoop', 5.00, 'https://grandbaby-cakes.com/wp-content/uploads/2023/06/Strawberry-Shortcake-Ice-Cream0336-683x1024.jpg', 'Dessert', 1),
(11, 7, 'Pepperoni Pizza', 'Pizza with beef pepperoni', 25.00, 'https://bing.com/th?id=OSK.49280db00dd562a3e1e558e0cdc07a3a', 'Main', 1),
(12, 7, 'Veggie Pizza', 'Mixed vegetables on cheese pizza', 22.00, 'https://th.bing.com/th/id/R.5f1d23e02f7b191b66ac1cc91eaf1116?rik=yRab8jEYjwBMsw&pid=ImgRaw&r=0', 'Main', 1),
(13, 8, 'Margherita Pizza', 'Classic tomato and cheese pizza', 20.00, 'https://tse4.mm.bing.net/th/id/OIP.khPwxHGxDlj1zHBQwMBnXAHaLJ?rs=1&pid=ImgDetMain&o=7&rm=3', 'Main', 1),
(14, 8, 'Garlic Bread', 'Toasted bread with garlic and herbs', 6.00, 'https://bing.com/th?id=OSK.0e3fd764973fc079eba14ccc8951b333', 'Sides', 1),
(15, 11, 'Falafel Wrap', 'Delicious falafel with fresh veggies and tahini sauce', 7.50, 'https://tse1.mm.bing.net/th/id/OIP.DWpsYkLPpDYLgVyGachFOgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', 'Main', 1),
(16, 11, 'Labneh Plate', 'Creamy labneh served with olive oil and zaatar', 5.00, 'https://tse3.mm.bing.net/th/id/OIP.dgo9_C879Syisj6J4jTCKgHaFY?rs=1&pid=ImgDetMain&o=7&rm=3', 'Appetizer', 1),
(17, 9, 'Spicy Chicken Wings', 'Crispy wings tossed in hot sauce', 10.00, 'https://www.eatloveeats.com/wp-content/uploads/2021/11/Sticky-Spicy-Baked-Chicken-Wings-Featured-Image.jpg', 'Appetizer', 1),
(18, 9, 'Beef Shawarma', 'Marinated beef with garlic sauce in pita bread', 14.00, 'https://tse2.mm.bing.net/th/id/OIP.HHgI6eBp5nOEJUi5gwO8bAHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', 'Main', 1),
(19, 10, 'Veggie Burger', 'Grilled veggie patty with lettuce and tomato', 12.00, 'https://tse4.mm.bing.net/th/id/OIP.tYPcBnTxuEEyOHt6NAbCQAHaE8?rs=1&pid=ImgDetMain&o=7&rm=3', 'Main', 1),
(20, 10, 'Onion Rings', 'Golden fried onion rings with dipping sauce', 6.50, 'https://tse1.mm.bing.net/th/id/OIP.cbq9lzvNleho1-0-9qlXdQHaLH?rs=1&pid=ImgDetMain&o=7&rm=3', 'Sides', 1),
(23, 12, 'Baklava', 'Sweet pastry with nuts and honey syrup', 7.00, 'https://beewellhoneyfarm.com/wp-content/uploads/2019/11/honey-baklava-1200px.jpg', 'Dessert', 1),
(24, 12, 'Knafeh', 'Traditional sweet cheese pastry with syrup', 9.50, 'https://th.bing.com/th/id/R.38fffb42c798e41e1ca8d288c77aca54?rik=U4U8Hr3%2bi5EX7A&pid=ImgRaw&r=0', 'Dessert', 1),
(25, 7, 'BBQ Chicken Pizza', 'Pizza topped with BBQ chicken and onions', 26.00, 'https://tse3.mm.bing.net/th/id/OIP.DFBdtlszPpuTwBfNdN2rmQHaLH?rs=1&pid=ImgDetMain&o=7&rm=3', 'Main', 1),
(26, 7, 'Mushroom Pizza', 'Pizza with mushrooms and mozzarella cheese', 24.00, 'https://th.bing.com/th/id/R.fb4d3fa0d265b13104d4e31c4a1a187f?rik=AxoZiiwGj4xsVA&pid=ImgRaw&r=0', 'Main', 1),
(27, 8, 'Caesar Salad', 'Fresh romaine with Caesar dressing and croutons', 11.00, 'https://cdn.momsdish.com/wp-content/uploads/2020/01/Caesar-Salad-Recipe-09-450x675.jpg', 'Appetizer', 1),
(28, 8, 'Garlic Knots', 'Soft bread knots brushed with garlic butter', 5.50, 'https://th.bing.com/th/id/R.7c9b7cc8b57a69076c017bcc8256419b?rik=%2bPRWZlFtDcKIAg&pid=ImgRaw&r=0', 'Sides', 1),
(29, 13, 'Mocha', 'hot mocha', 12.00, 'https://th.bing.com/th/id/OIP.NIGztMbdYyH2mmXHUiw6QgHaE8?w=292&h=195&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3', '', 1),
(30, 13, 'coffee', 'coffee with milk', 10.00, 'https://fullcoffeeroast.com/wp-content/uploads/2021/04/coffee-with-a-creamer.jpg', '', 1),
(31, 14, 'Classic Burger', 'Beef patty, cheddar cheese, lettuce, tomato, onion, special sauce', 30.00, 'https://th.bing.com/th/id/OIP.8i-Nm_K8jwwuPdi3VSMHRwHaHa?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `restaurant_id` int(11) NOT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `menu_item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `restaurants`
--

CREATE TABLE `restaurants` (
  `id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `latitude` varchar(50) DEFAULT NULL,
  `longitude` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `restaurants`
--

INSERT INTO `restaurants` (`id`, `owner_id`, `name`, `address`, `phone`, `logo`, `latitude`, `longitude`) VALUES
(7, 5, 'Gorilla Pizza', 'Al_Bireh', '022423442', 'https://tse4.mm.bing.net/th/id/OIP.gtq1K5cnnOe1rL-hZ9McAwHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', '31.906508343548257', '35.21522666389129'),
(8, 8, 'Mr Pizza', 'Batn Al Hawa', '02243543', 'https://tse4.mm.bing.net/th/id/OIP.qR4h2Pbxwi2L04gKTJKMIgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', '31.899025667854364', '35.194810853618414'),
(9, 9, 'Mr Tacos', 'Al_Tireh', '0234564441', 'https://images.getbento.com/accounts/43edf8698d045414a7d177c07fb37c15/media/images/42632LOGO.png', '31.900934', '35.193676'),
(10, 9, 'BNB', 'Al_Ersal', '024353535', 'https://media-cdn.tripadvisor.com/media/photo-s/28/5f/c1/59/bnb-logo.jpg', '31.920364', '35.210818'),
(11, 10, 'Forn Wa 3ajeen', 'Ramallah', '0599290543', 'https://images.deliveryhero.io/image/talabat/restaurants/LOGO_FORN_WA_AJEEEN_636563745470296634.jpg', '31.890296', '35.206161'),
(12, 11, 'Vanilla', 'Al_Ersal', '03434332', 'https://tse4.mm.bing.net/th/id/OIP.82CMMAF9jqPHboi91pni1gHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', '31.92121811983603', '35.20922295836867'),
(13, 7, 'Croissant House', 'Rammallah', '+97092375092', 'https://www.shutterstock.com/image-vector/croissant-logo-vector-graphics-linear-600nw-2260407825.jpg', '32.22419048547873', '35.24844466046184'),
(14, 12, 'ORGADA', 'Ramallah', '0224363465', 'https://tse2.mm.bing.net/th/id/OIP._sP3yhK4mzl_NuCjcZVmQQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', '35.19204664660139', '31.90743212705425');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) DEFAULT 'customer'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `gender`, `dob`, `location`, `phone`, `email`, `password`, `role`) VALUES
(2, 'dalia', 'Male', '2000-01-02', 'aaaa', '1111', 'dalia@gmail.com', 'Daliatareq123#', 'customer'),
(3, 'issam', 'Male', '2003-11-11', 'Ramallah', '0599144126', 'i@gmail.com', 'Issam123@', 'customer'),
(4, 'Sham', 'Female', '2016-09-16', 'al_bireh', '0599290543', 'sham@gmail.com', 'Sham123@', 'owner'),
(5, 'Mayar', 'Female', '2000-01-12', 'Rammallah', '0599343562', 'mayar@gmail.com', 'Mayar123@', 'owner'),
(6, 'maher', 'Male', '2000-01-17', 'mmm', '00', 'm@', 'Maher123@', 'owner'),
(7, 'Dalia', 'Male', '2000-01-13', 'Al_Bireh', '0000', 'd@gmail.com', 'Dalia123@', 'owner'),
(8, 'Jamal', 'Male', '1964-01-21', 'Ramallah', '059978656', 'jamal@gmail.com', 'Jamal123@', 'owner'),
(9, 'Noor', 'Female', '2006-01-04', 'Nables', '05923453', 'noor@gmail.com', 'Noor123@', 'owner'),
(10, 'Tareq', 'Male', '1979-02-28', 'Al_Bireh', '0599290543', 'tareq@gmail.com', 'Tareq123@', 'owner'),
(11, 'Nada', 'Female', '2009-02-09', 'Al-Bireh', '0599123457', 'nada@gmail.com', 'Nada123@', 'owner'),
(12, 'Nada Taweel', 'Female', '2009-02-09', 'Rammallah', '0599290543', 'nada1@gmail.com', 'Nada123@', 'owner');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `menu_item_id` (`menu_item_id`);

--
-- Indexes for table `restaurants`
--
ALTER TABLE `restaurants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `restaurants`
--
ALTER TABLE `restaurants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `restaurants`
--
ALTER TABLE `restaurants`
  ADD CONSTRAINT `restaurants_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
