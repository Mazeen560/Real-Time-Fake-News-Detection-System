-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2024 at 07:26 AM
-- Server version: 10.4.11-MariaDB
-- PHP Version: 7.4.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fakenews`
--

-- --------------------------------------------------------

--
-- Table structure for table `tblfinaldata`
--

CREATE TABLE `tblfinaldata` (
  `id` int(10) NOT NULL,
  `title` varchar(100) NOT NULL,
  `media` varchar(100) NOT NULL,
  `descr` varchar(800) NOT NULL,
  `urllink` varchar(800) NOT NULL,
  `labl` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblfinaldata`
--

INSERT INTO `tblfinaldata` (`id`, `title`, `media`, `descr`, `urllink`, `labl`) VALUES
(473, 'Rahul Gandhi pays tributes to former PM Indira Gandhi on her death anniversary', 'The Economic Times', 'On Indira Gandhi\'s death anniversary, Rahul Gandhi paid tribute to the former Prime Minister at Shakti Sthal in New Delhi, highlighting her sacrifice for...', 'https://m.economictimes.com/news/india/rahul-gandhi-pays-tributes-to-former-pm-indira-gandhi-on-her-death-anniversary/articleshow/114804482.cms&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBhAC&usg=AOvVaw1SAjxLVKsVYW3FfMzn6wCr', 'REAL'),
(474, 'Rahul Gandhi Pays Tribute To Indira Gandhi On Her Death Anniversary', 'ABP Live', 'Rahul Gandhi paid tribute to former Prime Minister of India Indira Gandhi on her death anniversary, honoring her leadership and sacrifices for India\'s...', 'https://news.abplive.com/news/india/indira-gandhi-death-anniversary-rahul-gandhi-mallikarjun-kharge-congress-pay-tribute-1728183&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQICRAC&usg=AOvVaw27UOEvmYx2yatgMZuNJ0ps', 'REAL'),
(475, 'Indira Gandhi Death Anniversary: Rahul Gandhi Óñ¿ÓÑç ÓñªÓñ¥ÓñªÓÑÇ ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ', 'YouTube', 'Indira Gandhi Death Anniversary: Rahul Gandhi Óñ¿ÓÑç ÓñªÓñ¥ÓñªÓÑÇ ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ ÓñòÓÑï ÓñªÓÑÇ ÓñÂÓÑìÓñ░ÓñªÓÑìÓñºÓñ¥ÓñéÓñ£Óñ▓Óñ┐, Óñ¿Óñ£Óñ░ ÓñåÓñÅ ÓñçÓñ«ÓÑïÓñÂÓñ¿Óñ▓! #livehindustan #rahulgandhi #indiragandhi Óñ▓ÓÑïÓñòÓñ©Óñ¡Óñ¥ Óñ«ÓÑçÓñé ÓñÁÓñ┐Óñ¬ÓñòÓÑìÓñÀ ÓñòÓÑç Óñ¿ÓÑçÓññÓñ¥ ÓñöÓñ░ ÓñòÓñ¥ÓñéÓñùÓÑìÓñ░ÓÑçÓñ© Óñ¬Óñ¥Óñ░ÓÑìÓñƒÓÑÇ ÓñòÓÑç...', 'https://www.youtube.com/watch%3Fv%3D1A2QxaMGYF4&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIAhAC&usg=AOvVaw0XlxfE6V_0ULJErzcNz04d', 'FAKE'),
(476, 'Indira Gandhi Death Anniversary: Rahul Gandhi-Congress Óñ¿ÓÑçÓññÓñ¥ÓñôÓñé Óñ¿ÓÑç ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ', 'YouTube', 'Indira Gandhi Death Anniversary: ÓñåÓñ£ Óñ¡Óñ¥Óñ░Óññ ÓñòÓÑç Óñ¬ÓÑéÓñ░ÓÑìÓñÁ Óñ¬ÓÑìÓñ░ÓñºÓñ¥Óñ¿Óñ«ÓñéÓññÓÑìÓñ░ÓÑÇ ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ (Indira Gandhi) ÓñòÓÑÇ Óñ¬ÓÑüÓñúÓÑìÓñ»ÓññÓñ┐ÓñÑÓñ┐ Óñ╣ÓÑêÓÑñ ÓñÉÓñ©ÓÑç Óñ«ÓÑçÓñé Óñ¬ÓÑéÓñ░ÓÑìÓñÁ Óñ¬ÓÑÇÓñÅÓñ« ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ ÓñòÓÑÇ Óñ¬ÓÑüÓñúÓÑìÓñ»ÓññÓñ┐ÓñÑÓñ┐ Óñ¬Óñ░ ÓñòÓñ¥ÓñéÓñùÓÑìÓñ░ÓÑçÓñ© (congress) Óñ¿ÓÑçÓññÓñ¥ Óñ░Óñ¥Óñ╣ÓÑüÓñ▓ ÓñùÓñ¥ÓñéÓñºÓÑÇ (Rahul...', 'https://www.youtube.com/watch%3Fv%3DoU4QBbDaiM8&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBBAC&usg=AOvVaw2iavtJMpU96xjq3sywA4Al', 'FAKE'),
(477, '\'When my father died ...\': Rahul GandhiÔÇÖs moving appeal for Priyanka in Wayanad', 'Times of India', 'India News: Rahul Gandhi urged Wayanad\'s residents to support his sister, Priyanka Gandhi, in her electoral debut. He emphasized their joint commitment to...', 'https://timesofindia.indiatimes.com/india/when-my-father-died-rahul-gandhis-moving-appeal-for-priyanka-in-wayanad/articleshow/114501857.cms&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBRAC&usg=AOvVaw206P9fq6E54brU0OeiNcz1', 'REAL'),
(478, 'Rahul Gandhi hits at government over death of two Agniveer recruits in Nashik', 'The Hindu', 'Rahul Gandhi asked why the two Agniveers would not get the same pension and benefits as other martyred soldiers and said that he would keep fighting against...', 'https://www.thehindu.com/news/national/rahul-gandhi-hits-at-government-over-death-of-two-agniveer-recruits-in-nashik/article68749151.ece&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBxAC&usg=AOvVaw2rtKJU_hZIVY-dvTvB9qeM', 'FAKE'),
(479, 'Extraordinary human being: PM Modi, Rahul Gandhi, others mourn Ratan Tata', 'India Today', 'Prime Minister Narendra Modi on Thursday condoled the death of veteran industrialist and Tata Sons Chairman Emeritus Ratan Tata, calling him a visionary...', 'https://www.indiatoday.in/india/story/pm-modi-industrialist-ratan-tata-death-condolences-business-leader-compassionate-soul-2614393-2024-10-10&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIARAC&usg=AOvVaw0nChf6WiVoSboyxTUYSK2R', 'FAKE'),
(480, 'EY employee death: Rahul Gandhi assures Anna Sebastian PerayilÔÇÖs parents to fight for improving wo', 'The Hindu', 'Rahul Gandhi promises to fight for better working conditions after tragic death of Anna Sebastian Perayil at EY.', 'https://www.thehindu.com/news/national/ey-employee-death-rahul-assures-annas-parents-to-fight-for-improving-working-conditions/article68667299.ece&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIABAC&usg=AOvVaw3ray6OkJaAywXS1u5DQat_', 'FAKE'),
(481, 'EY employee death: Rahul Gandhi speaks with Anna\'s parents, says ÔÇÿI promisedÔÇªÔÇÖ', 'Hindustan Times', 'Rahul Gandhi has assured the grieving parents of Anna Sebastian Perayil, a 26-year-old chartered accountant who died under alleged extreme work pressure at...', 'https://www.hindustantimes.com/india-news/ey-employee-death-rahul-gandhi-speaks-with-annas-parents-says-i-promised-101726934349733.html&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIAxAC&usg=AOvVaw3JgQ2JTaEpSkHsQmC1JYl0', 'FAKE'),
(482, 'EY employee death: Rahul Gandhi speaks to kin, vows to \'personally fight\' for justice', 'Times of India', 'India News: Rahul Gandhi has spoken to the parents of Anna Sebastian, a 26-year-old EY employee who died due to work-related stress.', 'https://timesofindia.indiatimes.com/india/ey-employee-death-rahul-gandhi-speaks-to-kin-vows-to-personally-fight-for-justice/articleshow/113549202.cms&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQICBAC&usg=AOvVaw1fRqcnG68wkaaldQs2zoZr', 'FAKE');

-- --------------------------------------------------------

--
-- Table structure for table `tblfinalresult`
--

CREATE TABLE `tblfinalresult` (
  `id` int(10) NOT NULL,
  `output` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblfinalresult`
--

INSERT INTO `tblfinalresult` (`id`, `output`) VALUES
(1, '[\'FAKE\']');

-- --------------------------------------------------------

--
-- Table structure for table `tblinput`
--

CREATE TABLE `tblinput` (
  `id` int(10) NOT NULL,
  `fromdate` varchar(100) NOT NULL,
  `todate` varchar(100) NOT NULL,
  `news` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblinput`
--

INSERT INTO `tblinput` (`id`, `fromdate`, `todate`, `news`) VALUES
(1, '12/01/2024', '12/09/2024', 'Rahul Gandhi died');

-- --------------------------------------------------------

--
-- Table structure for table `tblrealtimenews`
--

CREATE TABLE `tblrealtimenews` (
  `id` int(10) NOT NULL,
  `title` varchar(100) NOT NULL,
  `media` varchar(100) NOT NULL,
  `descr` varchar(800) NOT NULL,
  `urllink` varchar(800) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblrealtimenews`
--

INSERT INTO `tblrealtimenews` (`id`, `title`, `media`, `descr`, `urllink`) VALUES
(766, 'Rahul Gandhi pays tributes to former PM Indira Gandhi on her death anniversary', 'The Economic Times', 'On Indira Gandhi\'s death anniversary, Rahul Gandhi paid tribute to the former Prime Minister at Shakti Sthal in New Delhi, highlighting her sacrifice for...', 'https://m.economictimes.com/news/india/rahul-gandhi-pays-tributes-to-former-pm-indira-gandhi-on-her-death-anniversary/articleshow/114804482.cms&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBhAC&usg=AOvVaw1SAjxLVKsVYW3FfMzn6wCr'),
(767, 'Rahul Gandhi Pays Tribute To Indira Gandhi On Her Death Anniversary', 'ABP Live', 'Rahul Gandhi paid tribute to former Prime Minister of India Indira Gandhi on her death anniversary, honoring her leadership and sacrifices for India\'s...', 'https://news.abplive.com/news/india/indira-gandhi-death-anniversary-rahul-gandhi-mallikarjun-kharge-congress-pay-tribute-1728183&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQICRAC&usg=AOvVaw27UOEvmYx2yatgMZuNJ0ps'),
(768, 'Indira Gandhi Death Anniversary: Rahul Gandhi Óñ¿ÓÑç ÓñªÓñ¥ÓñªÓÑÇ ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ', 'YouTube', 'Indira Gandhi Death Anniversary: Rahul Gandhi Óñ¿ÓÑç ÓñªÓñ¥ÓñªÓÑÇ ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ ÓñòÓÑï ÓñªÓÑÇ ÓñÂÓÑìÓñ░ÓñªÓÑìÓñºÓñ¥ÓñéÓñ£Óñ▓Óñ┐, Óñ¿Óñ£Óñ░ ÓñåÓñÅ ÓñçÓñ«ÓÑïÓñÂÓñ¿Óñ▓! #livehindustan #rahulgandhi #indiragandhi Óñ▓ÓÑïÓñòÓñ©Óñ¡Óñ¥ Óñ«ÓÑçÓñé ÓñÁÓñ┐Óñ¬ÓñòÓÑìÓñÀ ÓñòÓÑç Óñ¿ÓÑçÓññÓñ¥ ÓñöÓñ░ ÓñòÓñ¥ÓñéÓñùÓÑìÓñ░ÓÑçÓñ© Óñ¬Óñ¥Óñ░ÓÑìÓñƒÓÑÇ ÓñòÓÑç...', 'https://www.youtube.com/watch%3Fv%3D1A2QxaMGYF4&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIAhAC&usg=AOvVaw0XlxfE6V_0ULJErzcNz04d'),
(769, 'Indira Gandhi Death Anniversary: Rahul Gandhi-Congress Óñ¿ÓÑçÓññÓñ¥ÓñôÓñé Óñ¿ÓÑç ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ', 'YouTube', 'Indira Gandhi Death Anniversary: ÓñåÓñ£ Óñ¡Óñ¥Óñ░Óññ ÓñòÓÑç Óñ¬ÓÑéÓñ░ÓÑìÓñÁ Óñ¬ÓÑìÓñ░ÓñºÓñ¥Óñ¿Óñ«ÓñéÓññÓÑìÓñ░ÓÑÇ ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ (Indira Gandhi) ÓñòÓÑÇ Óñ¬ÓÑüÓñúÓÑìÓñ»ÓññÓñ┐ÓñÑÓñ┐ Óñ╣ÓÑêÓÑñ ÓñÉÓñ©ÓÑç Óñ«ÓÑçÓñé Óñ¬ÓÑéÓñ░ÓÑìÓñÁ Óñ¬ÓÑÇÓñÅÓñ« ÓñçÓñéÓñªÓñ┐Óñ░Óñ¥ ÓñùÓñ¥ÓñéÓñºÓÑÇ ÓñòÓÑÇ Óñ¬ÓÑüÓñúÓÑìÓñ»ÓññÓñ┐ÓñÑÓñ┐ Óñ¬Óñ░ ÓñòÓñ¥ÓñéÓñùÓÑìÓñ░ÓÑçÓñ© (congress) Óñ¿ÓÑçÓññÓñ¥ Óñ░Óñ¥Óñ╣ÓÑüÓñ▓ ÓñùÓñ¥ÓñéÓñºÓÑÇ (Rahul...', 'https://www.youtube.com/watch%3Fv%3DoU4QBbDaiM8&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBBAC&usg=AOvVaw2iavtJMpU96xjq3sywA4Al'),
(770, '\'When my father died ...\': Rahul GandhiÔÇÖs moving appeal for Priyanka in Wayanad', 'Times of India', 'India News: Rahul Gandhi urged Wayanad\'s residents to support his sister, Priyanka Gandhi, in her electoral debut. He emphasized their joint commitment to...', 'https://timesofindia.indiatimes.com/india/when-my-father-died-rahul-gandhis-moving-appeal-for-priyanka-in-wayanad/articleshow/114501857.cms&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBRAC&usg=AOvVaw206P9fq6E54brU0OeiNcz1'),
(771, 'Rahul Gandhi hits at government over death of two Agniveer recruits in Nashik', 'The Hindu', 'Rahul Gandhi asked why the two Agniveers would not get the same pension and benefits as other martyred soldiers and said that he would keep fighting against...', 'https://www.thehindu.com/news/national/rahul-gandhi-hits-at-government-over-death-of-two-agniveer-recruits-in-nashik/article68749151.ece&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIBxAC&usg=AOvVaw2rtKJU_hZIVY-dvTvB9qeM'),
(772, 'Extraordinary human being: PM Modi, Rahul Gandhi, others mourn Ratan Tata', 'India Today', 'Prime Minister Narendra Modi on Thursday condoled the death of veteran industrialist and Tata Sons Chairman Emeritus Ratan Tata, calling him a visionary...', 'https://www.indiatoday.in/india/story/pm-modi-industrialist-ratan-tata-death-condolences-business-leader-compassionate-soul-2614393-2024-10-10&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIARAC&usg=AOvVaw0nChf6WiVoSboyxTUYSK2R'),
(773, 'EY employee death: Rahul Gandhi assures Anna Sebastian PerayilÔÇÖs parents to fight for improving wo', 'The Hindu', 'Rahul Gandhi promises to fight for better working conditions after tragic death of Anna Sebastian Perayil at EY.', 'https://www.thehindu.com/news/national/ey-employee-death-rahul-assures-annas-parents-to-fight-for-improving-working-conditions/article68667299.ece&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIABAC&usg=AOvVaw3ray6OkJaAywXS1u5DQat_'),
(774, 'EY employee death: Rahul Gandhi speaks with Anna\'s parents, says ÔÇÿI promisedÔÇªÔÇÖ', 'Hindustan Times', 'Rahul Gandhi has assured the grieving parents of Anna Sebastian Perayil, a 26-year-old chartered accountant who died under alleged extreme work pressure at...', 'https://www.hindustantimes.com/india-news/ey-employee-death-rahul-gandhi-speaks-with-annas-parents-says-i-promised-101726934349733.html&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQIAxAC&usg=AOvVaw3JgQ2JTaEpSkHsQmC1JYl0'),
(775, 'EY employee death: Rahul Gandhi speaks to kin, vows to \'personally fight\' for justice', 'Times of India', 'India News: Rahul Gandhi has spoken to the parents of Anna Sebastian, a 26-year-old EY employee who died due to work-related stress.', 'https://timesofindia.indiatimes.com/india/ey-employee-death-rahul-gandhi-speaks-to-kin-vows-to-personally-fight-for-justice/articleshow/113549202.cms&ved=2ahUKEwjlrMj-hpqKAxUUH7kGHTjJCxEQxfQBegQICBAC&usg=AOvVaw1fRqcnG68wkaaldQs2zoZr');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tblfinaldata`
--
ALTER TABLE `tblfinaldata`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblfinalresult`
--
ALTER TABLE `tblfinalresult`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblinput`
--
ALTER TABLE `tblinput`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblrealtimenews`
--
ALTER TABLE `tblrealtimenews`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tblfinaldata`
--
ALTER TABLE `tblfinaldata`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=483;

--
-- AUTO_INCREMENT for table `tblfinalresult`
--
ALTER TABLE `tblfinalresult`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblinput`
--
ALTER TABLE `tblinput`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblrealtimenews`
--
ALTER TABLE `tblrealtimenews`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=776;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
