-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 19, 2026 at 09:16 PM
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
-- Database: `users_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `FirstName` varchar(255) NOT NULL,
  `LastName` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Role` enum('user','admin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `FirstName`, `LastName`, `Email`, `Password`, `Role`) VALUES
(1, 'Tanzil', 'Alok', 'tanzilalok@gmail.com', '$2y$10$FE5i3WHYMFszNUOkn/NI5OW15NXXshWbUPW.zYrzKfTam6TmqUOD.', 'user'),
(2, 'samira', 'khan', 'samirakhan@gmail.com', '$2y$10$cJB2UAEPVSLSa8smHDh5TOPGh6CGZzpjniRRD4ptX1vSKto0o0Igm', 'admin'),
(3, 'Monira', 'Akter', 'moniraakter@gmail.com', '$2y$10$nScyCPSytgrDu.QX4CG8Y.qkJkh1G78EPCdrb5hToWNgw7P1/Yfma', 'user'),
(4, 'sabbir', 'ahmed', 'sabbirahmed@gmail.com', '$2y$10$IhthSJNdlWlVt5fyf4e8OOQjfv0/van8syFpg3uKsemhBYbbOEH6K', 'user'),
(5, 'mehedi', 'hasan', 'mehedihasan@gmail.com', '$2y$10$nP9QdThCGBN7g0L6Ag4aZumIlHdJLViQYMS.5iTIypHt3ZZKJOehy', 'user'),
(6, 'anas', 'khan', 'anaskhan@gmail.com', '$2y$10$Ip1OAUSuWnAHuJJHd3ZEeuQ84dAMv90/4Ed88RNh21JdXhP/NOSCa', 'admin'),
(7, 'anas', 'islam', 'anasislam@gmail.com', '$2y$10$GVx.BhR3PpP.CFEIyL0x8.Mladsb5LOB36f5/6OoLsbLeOFZFNQj2', 'admin'),
(8, 'mithila', 'tabassub', 'mithilatabassum@gmail.com', '$2y$10$QIdfspYaHyRp4OsLeiEwf.WOdShaytjN40LhwYlgW7alTi1FZ6zjG', 'admin'),
(9, 'shamim', 'matbor', 'shamimmatbor@gmail.com', '$2y$10$7kSWJzon6Av.Hr2kH9s8bOoicN9zNL7GidrY9srE/F9LglCCRo6Nu', 'user'),
(10, 'ardita', 'afrin', 'arditaafrin@gmail.com', '$2y$10$y68U90QjH/PEecIMFjGx9uKATY8dSP439CxCMZ2sUPSTsSq4H3a5u', 'user'),
(11, 'iffat', 'jahan', 'iffatjahan@gmail.com', '$2y$10$TYlSZRbGiOXXO.K2AydkeObfGnH8U7q2DmPfHo4BfEQpC85eJvBAS', 'user'),
(12, 'abcd', 'efgh', 'abcdefgh@gmail.com', '$2y$10$WpzRwrP0NTUtnsCHnwD09u7J5OAdMcGL4bfzCGyhWlFYL.7ipIP9C', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email_unique` (`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
