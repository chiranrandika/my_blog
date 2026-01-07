-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 07, 2026 at 11:36 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `blog_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author_name` varchar(100) NOT NULL,
  `content` text NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `title`, `author_name`, `content`, `image_path`, `created_at`) VALUES
(1, 'The Future of Cybersecurity : AI-Driven Attacks and Zero Trust', 'P. Chiran Randika', 'In the rapidly evolving digital landscape of 2026, cybersecurity has become more critical than ever. As technology advances, so do the tactics of cybercriminals. Here are the top trends shaping the future of digital security.\r\n\r\n1. AI-Powered Cyberattacks Artificial Intelligence is a double-edged sword. While security experts use AI to detect threats, hackers are now using it to automate attacks. AI can generate convincing phishing emails that are almost impossible to distinguish from real ones. It can also adapt malware in real-time to bypass traditional firewalls.\r\n\r\n2. The Rise of Zero Trust Architecture The old security model of \"trust but verify\" is dead. The new standard is \"Zero Trust.\" This means that no device or user is trusted by default, even if they are inside the corporate network. Every access request must be fully authenticated, authorized, and encrypted.\r\n\r\n3. Quantum Computing Threats With the development of quantum computers, traditional encryption methods like RSA are at risk. Cybersecurity experts are now racing to develop \"quantum-resistant\" encryption standards to protect sensitive data from future threats.\r\n\r\n4. Deepfakes in Social Engineering Deepfake technology has improved significantly. Attackers are now using deepfake voice and video to impersonate CEOs and company executives to trick employees into transferring money or sharing sensitive passwords.\r\n\r\nConclusion As we move forward, awareness is our best defense. Organizations and individuals must stay updated on these trends to protect their digital lives.', 'uploads/CS.jpg', '2026-01-07 08:01:19'),
(2, 'Inside the Dark Web : Myths, Reality, and Safety', 'Cyber Scout', 'The internet is huge, but most of us only see a tiny fraction of it. To understand the Dark Web, we often use the \"Iceberg\" analogy.\r\n\r\n1. The Surface Web (The Tip of the Iceberg) This is the part of the internet we use every day. Websites like Google, Facebook, YouTube, and Wikipedia are here. It makes up only about 4% of the entire web and can be accessed by standard search engines.\r\n\r\n2. The Deep Web Below the surface lies the Deep Web. This isn\'t necessarily dangerous; it simply refers to data that isn\'t indexed by search engines. This includes online banking accounts, medical records, and private academic databases.\r\n\r\n3. The Dark Web Hidden deep at the bottom is the Dark Web. You cannot access it with Chrome or Edge. It requires special browsers like Tor (The Onion Router), which encrypts traffic through multiple layers of servers to hide the user\'s identity.\r\n\r\nIs it all Bad? Not necessarily. While the Dark Web is infamous for illegal marketplaces and cybercrime, it is also used by:\r\n\r\n    Journalists & Whistleblowers: To communicate safely in countries with heavy censorship.\r\n\r\n    Law Enforcement: To track down cybercriminals.\r\n\r\nConclusion Curiosity about the Dark Web is common, but accessing it comes with significant risks. For the average user, the standard protections of the Surface Web are usually enough.', 'uploads/deep-web-cover.jpg', '2026-01-07 08:08:46'),
(3, 'Why Linux Rules the Tech World : From Servers to Space', 'System Admin', 'When you think of operating systems, you might think of Windows or macOS. But the truth is, the internet runs on Linux.\r\n\r\nWhat is Linux? Linux is an open-source operating system created by Linus Torvalds in 1991. Unlike Windows, it is free to use and modify. This openness has made it the backbone of modern technology.\r\n\r\nWhere is it used? You might be using Linux right now without knowing it!\r\n\r\n    Android Phones: Android is built on the Linux kernel.\r\n\r\n    The Cloud: AWS, Google Cloud, and Microsoft Azure run mostly on Linux servers.\r\n\r\n    Supercomputers: The top 500 fastest supercomputers in the world all run Linux.\r\n\r\nWhy Developers Love It\r\n\r\n    Security: Linux is less prone to viruses and malware compared to other operating systems.\r\n\r\n    The Command Line: The Linux Terminal gives developers absolute control over the system, making it perfect for programming and automation.\r\n\r\n    Customization: With \"Distributions\" (Distros) like Ubuntu, Kali, and Fedora, you can choose a version of Linux that fits your exact needs.\r\n\r\nConclusion If you want a career in software engineering, cybersecurity, or cloud computing, learning Linux is not just an optionâ€”it is a necessity. Start with a user-friendly version like Ubuntu and explore the power of open source!', 'uploads/logo.png', '2026-01-07 08:10:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
