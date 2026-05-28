-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 28, 2026 at 09:02 AM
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
-- Database: `lesserafimdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `history`
--

CREATE TABLE `history` (
  `HistoryID` int(11) NOT NULL,
  `Title` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `history`
--

INSERT INTO `history` (`HistoryID`, `Title`) VALUES
(1, 'PRE-DEBUT:'),
(2, 'THE TERMINATION OF KIM GARAM:');

-- --------------------------------------------------------

--
-- Table structure for table `historyimages`
--

CREATE TABLE `historyimages` (
  `ImageID` int(11) NOT NULL,
  `HistoryID` int(11) NOT NULL,
  `ImagePath` varchar(500) NOT NULL,
  `Name` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `historyimages`
--

INSERT INTO `historyimages` (`ImageID`, `HistoryID`, `ImagePath`, `Name`) VALUES
(1, 1, 'Photos/Bang_Si-hyuk.jpg', 'Bang Si-Hyuk'),
(2, 2, 'Photos/le-sserafim-kim-garam.jpg', 'Kim Ga-ram');

-- --------------------------------------------------------

--
-- Table structure for table `historyparts`
--

CREATE TABLE `historyparts` (
  `PartID` int(11) NOT NULL,
  `HistoryID` int(11) NOT NULL,
  `PartNumber` int(11) NOT NULL,
  `Content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `historyparts`
--

INSERT INTO `historyparts` (`PartID`, `HistoryID`, `PartNumber`, `Content`) VALUES
(1, 1, 1, 'Sakura made her acting debut in the movie Ano Hito Ano Hi in 2011. That year, she joined the Japanese idol group HKT48 as a \r\nfirst generation trainee. She was promoted to a full member of HKT48 Team H in 2012 and transferred to HKT48 Team KIV in 2014. After being with the group for 10 years, Sakura officially graduated on June 27, 2021. Sakura, Kim Chaewon and Huh Yunjin participated in the reality competition series Produce 48 in 2018. Yunjin represented Pledis Entertainment, which at the time was not owned Hybe Corporation, Source Music\'s parent company, while Chaewon represented Woollim Entertainment, her former label. After finishing in second and tenth place, respectively, Sakura and Chaewon were named to the final lineup of the show\'s project girl group Iz*One, promoting as members until its disbandment on April 29, 2021. Yunjin finished in 26th place and was eliminated in episode 11.\r\n\r\nPrior to joining the group, Kazuha trained as a professional ballerina. After passing an audition, she was personally scouted by Big Hit Music founder Bang Si-hyuk during her studies at Dutch National Ballet Academy in the Netherlands.'),
(2, 1, 2, 'Hong Eunchae was a student at Def Dance School for two years. She previously auditioned for JYP Entertainment and Pledis\r\nEntertainment before joining Source Music in 2021.'),
(3, 2, 3, 'On March 14, Source Music announced that they would launch a new girl group, with Miyawaki Sakura and Kim Chaewon set to be\r\nthe first members. On March 21, Hybe confirmed the group would officially debut in May. The members were revealed in \"The First Moment of Le Sserafim\" easers from April 4 to April 9 (in order: Sakura, Kim Garam, Hong Eunchae, Kim Chaewon, Kazuha, and Huh Yunjin).'),
(4, 2, 4, 'On April 13, Source Music announced that Le Sserafim would release their debut extended play (EP), Fearless, on May 2. Pre-orders for the EP surpassed 270,000 copies in seven days and 380,000 copies in sixteen days. On May 10, eight days after their debut, the group earned their first music show win on SBS MTV\'s The Show. Prior to the group\'s debut, Kim\r\nGaram became a subject of controversy. She was accused of bullying other students at her middle school and engaging in underage smoking and drinking. Hybe Corporation denied the allegations, claiming that Kim was the victim, not the perpetrator of bullying. \r\nThey expressed that they would take legal action against those who spread false rumors, and Kim was not removed from the debut lineup. On May 20, Hybe Corporation and Source Music issued a joint statement regarding Kim Garam\'s bullying allegations, announcing that she would take a hiatus due to the pending investigations and that Le Sserafim would temporarily promote as a five-member group. On July 20, the companies announced that Kim Garam would depart from the group and that her contract had \r\nbeen terminated, with Le Sserafim to continue as a five-member group.\r\n\r\nLe Sserafim released their second EP, Antifragile, on October 17. It marked their first release as five members, following Kim Garam\'s departure. The album reached number 14 on the Billboard 200, making Le Sserafim the fastest K-pop girl group to debut on the chart. In November 24, Hybe released a webtoon, titled Crimson Heart, based on the group\'s message to \"advance without fear\" through the platform Webtoon.');

-- --------------------------------------------------------

--
-- Table structure for table `hitsongs`
--

CREATE TABLE `hitsongs` (
  `SongID` int(11) NOT NULL,
  `SongName` varchar(50) NOT NULL,
  `Lyrics` text NOT NULL,
  `Link` varchar(500) NOT NULL,
  `Photo` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hitsongs`
--

INSERT INTO `hitsongs` (`SongID`, `SongName`, `Lyrics`, `Link`, `Photo`) VALUES
(1, 'ANTIFRAGILE', '[Refrain: All]\r\nAnti-ti-ti-ti-fragile, fragile\r\nAnti-ti-ti-ti-fragile\r\nAnti-ti-ti-ti-fragile, fragile\r\nAntifragile, antifragile\r\n\r\n[Verse 1: Chaewon, Yunjin, Kazuha]\r\nGasibatgil wiro ridin\'\r\nYou made me boost up (Ah-ah-ah-ah)\r\nGeojiseuro gadeuk chan party\r\nGaryeopjido ana\r\nNae dwie maldeuri mana\r\nNado cheom deunneun nae rival\r\nModu gidohae nae fallin\'\r\nGeu son wiro, I\'ma jump in (Yes, gimme that)\r\n\r\n[Pre-Chorus: Eunchae, Chaewon, Kazuha, Sakura]\r\nGeoreobwa wieom like a lion\r\nNunbichen geodaehan desire (Na-na-na, eh)\r\nDeo bueo, gasoline on fire\r\nBulgil soge dasi nara risin\' (Na-na-na, eh)\r\nItji ma naega dugo on toe shoes\r\nMuseun mari deo pillyohae\r\nMusi ma naega georeoon career\r\nI go to ride \'til I die, die\r\n\r\n[Chorus: Chaewon, Yunjin]\r\nDeo nopi gajulge\r\nNaega baratdeon segye jel wie (Ah-ah)\r\nTteoreojyeodo dwae\r\nI\'m antifragile, antifragile (Ah-ah)\r\nNan jigeum on my way\r\nGatdabeoryeo jwo neoui fairytale (Ah-ah)\r\nNow, you know my name\r\nI\'m antifragile, antifragile\r\n\r\n[Refrain: All]\r\nAnti-ti-ti-ti-fragile, fragile\r\nAnti-ti-ti-ti-fragile\r\nAnti-ti-ti-ti-fragile, fragile\r\nAntifragile, antifragile\r\n\r\n[Verse 2: Kazuha, Chaewon, Yunjin]\r\nLovey, lovey, lovey, dovey, dovey, dovey\r\nMeotdaero jeonghane naran aee daehae\r\nI don\'t know what to say\r\nI can\'t feel it\r\nTteugeoun gwansimeun, hwanyeong\r\nGwiyeoun jiltuneun, go ahead\r\nJul dallin inhyeongeun, no, thanks\r\nNae mirael sseul naui norae (Yeah, gimme that)\r\n\r\n[Pre-Chorus: Sakura, Eunchae, Kazuha, Chaewon]\r\nGeoreobwa wieom like a lion\r\nNunbichen geodaehan desire (Na-na-na, eh)\r\nDeo bueo gasoline on fire\r\nBulgil soge dasi nara risin\' (Na-na-na, eh)\r\nItji ma naega dugo on toe shoes\r\nMuseun mari deo pillyohae\r\nMusi ma naega georeoon career\r\nI go to ride \'til I die, die\r\n\r\n[Chorus: Sakura, Eunchae]\r\nDeo nopi gajulge\r\nNaega baratdeon segye jel wie (Ah-ah)\r\nTteoreojyeodo dwae\r\nI\'m antifragile, antifragile (Ah-ah)\r\nNan jigeum on my way\r\nGatdabeoryeo jwo neoui fairytale (Ah-ah)\r\nNow, you know my name\r\nI\'m antifragile, antifragile\r\n\r\n[Refrain: All]\r\nAnti-ti-ti-ti-fragile, fragile\r\nAnti-ti-ti-ti-fragile\r\nAnti-ti-ti-ti-fragile, fragile\r\nAntifragile, antifragile\r\n\r\n[Bridge: Kazuha, Eunchae, Yunjin, Sakura, *Chaewon*]\r\nWe can break it, baby\r\nRock it, twist it, lock it, baby\r\nAll I know is you can\'t chain me\r\n\'Cause I\'m gonna break out, gonna, gonna break out, out\r\nWe can break it, baby\r\nRock it, twist it, lock it, baby (Rock it, twist it, lock it, baby)\r\nAll I know is you can\'t chain me (All I know is you can\'t chain me)\r\n\'Cause I\'m gonna break out, gonna, gonna, break out, out (*Woah-oh-oh-oh, oh-oh*)\r\n\r\n[Chorus: Kazuha, Yunjin]\r\nDeo nopi gajulge\r\nNaega baratdeon segye jel wie (Ah-ah)\r\nTteoreojyeodo dwae\r\nI\'m antifragile, antifragile (Ah-ah)\r\nNan jigeum on my way\r\nGatdabeoryeo jwo neoui fairytale (Ah-ah)\r\nNow, you know my name\r\nI\'m antifragile, antifragile\r\n\r\n[Refrain: All]\r\nAnti-ti-ti-ti-fragile, fragile\r\nAnti-ti-ti-ti-fragile\r\nAnti-ti-ti-ti-fragile, fragile\r\nAntifragile, antifragile', 'https://youtu.be/pyf8cbqyfPs?si=z63Qlj-MFtzO3eVP', 'Photos/antifragile.png'),
(2, 'PERFECT NIGHT', '[Verse 1: Huh Yunjin, Hong Eunchae]\r\nMe and my girlies, we gon\' party \'til it\'s early\r\nGot me feelin\' otherworldly tonight\r\nCaught in some traffic but the radio is blastin\'\r\nDrop a red light and we\'ll sing it goodbye\r\n\r\n[Pre-Chorus: Sakura]\r\nOoh, ooh-ooh-ooh\r\nBy the mornin\', feel like magic\r\n\r\n[Chorus: Kim Chaewon, Kazuha]\r\nI got all I need, you know nothing else can beat\r\nThe way that I feel when I\'m dancin\' with my girls\r\nPerfect energy, yeah, we flawless, yeah, we free\r\nThere\'s no better feelin\' in the whole wide world\r\n\r\n[Post-Chorus: Huh Yunjin, Hong Eunchae]\r\nTonight\r\nI don\'t care what\'s wrong or right\r\nDon\'t start blowin\' up my line\r\nI\'d care at 11:59\r\nBut nothing counts after midnight\r\n\r\n[Verse 2: Sakura, Kazuha]\r\nCome and take a ride with me\r\nI got a crеdit card and some good company\r\nSome come through, makе the fit real good\r\nWhy you still stuck on loading? Waitin\' on you, babe\r\n\r\n[Pre-Chorus: Kim Chaewon]\r\nOoh, ooh-ooh-ooh\r\nNight to mornin\', live slow motion\r\n\r\n[Chorus: Sakura, Huh Yunjin]\r\nI got all I need, you know nothing else can beat\r\nThe way that I feel when I\'m dancin\' with my girls\r\nPerfect energy, yeah, we flawless, yeah, we free\r\nThere\'s no better feelin\' in the whole wide world\r\n\r\n[Post-Chorus: Hong Eunchae, Huh Yunjin]\r\nTonight\r\nI don\'t care what\'s wrong or right\r\nDon\'t start blowin\' up my line\r\nI\'d care at 11:59\r\nBut nothin\' counts after midnight\r\n\r\n[Interlude: Sakura]\r\nOh\r\nOh, oh (Ha-ha-ha)\r\n\r\n[Pre-Chorus: Kazuha]\r\nOoh, ooh-ooh-ooh\r\nBy the mornin\', feel like magic\r\n\r\n[Chorus: Hong Eunchae, Kim Chaewon, Huh Yunjin]\r\nI got all I need, you know nothing else can beat\r\nThe way that I feel when I\'m dancin\' with my girls (Yeah)\r\nPerfect energy, yeah, we flawless, yeah, we free (Uh-huh)\r\nThere\'s no better feelin\' in the whole wide world\r\n\r\n[Post-Chorus: Huh Yunjin, Kim Chaewon]\r\nTonight\r\nI don\'t care what\'s wrong or right\r\nDon\'t start blowin\' up my line\r\nI\'d care at 11:59\r\nDon\'t start blowin\' up my line', 'https://youtu.be/hLvWy2b857I?si=fmz1mxQI7oMcGPvm', 'Photos/perfect_night.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `mainpage`
--

CREATE TABLE `mainpage` (
  `MainPageID` int(11) NOT NULL,
  `LogoImage` varchar(500) NOT NULL,
  `LabelMembers` varchar(500) NOT NULL,
  `LabelHitSongs` varchar(500) NOT NULL,
  `LabelHistory` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mainpage`
--

INSERT INTO `mainpage` (`MainPageID`, `LogoImage`, `LabelMembers`, `LabelHitSongs`, `LabelHistory`) VALUES
(1, 'Photos/LE_SSERAFIM_logo.svg.png', 'Members', 'Hit Songs', 'History');

-- --------------------------------------------------------

--
-- Table structure for table `mainpageimages`
--

CREATE TABLE `mainpageimages` (
  `ImageID` int(11) NOT NULL,
  `MainPageID` int(11) NOT NULL,
  `ImagePath` varchar(500) NOT NULL,
  `ImageType` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mainpageimages`
--

INSERT INTO `mainpageimages` (`ImageID`, `MainPageID`, `ImagePath`, `ImageType`) VALUES
(2, 1, 'Photos/le sserafim buttom members new.jpg', 'MembersBtn'),
(3, 1, 'Photos/album cover button.jpg', 'SongsBtn'),
(4, 1, 'Photos/bookstack.jpg', 'HistoryBtn');

-- --------------------------------------------------------

--
-- Table structure for table `memberimages`
--

CREATE TABLE `memberimages` (
  `ImageID` int(11) NOT NULL,
  `MemberID` int(11) NOT NULL,
  `ImagePath` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `memberimages`
--

INSERT INTO `memberimages` (`ImageID`, `MemberID`, `ImagePath`) VALUES
(1, 1, 'Photos/Kim_Chae-won.jpg'),
(2, 2, 'Photos/sakura.jpg'),
(3, 3, 'Photos/Huh_Yunjin.png'),
(4, 4, 'Photos/Kazuha_image.jpg'),
(5, 5, 'Photos/hong_eunchae image.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `memberroles`
--

CREATE TABLE `memberroles` (
  `RoleID` int(11) NOT NULL,
  `MemberID` int(11) NOT NULL,
  `Role` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `memberroles`
--

INSERT INTO `memberroles` (`RoleID`, `MemberID`, `Role`) VALUES
(1, 1, 'Leader, Lead Vocalist, Dancer'),
(2, 2, 'Lead Rapper, Vocalist, Dancer, FOTG (Face of the Group)'),
(3, 3, 'Main Vocalist, Dancer, Centre'),
(4, 4, 'Main Dancer, Main Rapper, Vocalist'),
(5, 5, 'Lead Dancer, Vocalist, Maknae (youngest)');

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `MemberID` int(11) NOT NULL,
  `Name` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`MemberID`, `Name`) VALUES
(1, 'Kim Chaewon'),
(2, 'Sakura Miyawaki'),
(3, 'Huh Yunjin'),
(4, 'KAZUHA'),
(5, 'Hong Eunchae');

-- --------------------------------------------------------

--
-- Table structure for table `songimages`
--

CREATE TABLE `songimages` (
  `ImageID` int(11) NOT NULL,
  `SongID` int(11) NOT NULL,
  `ImagePath` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(500) NOT NULL,
  `password` varchar(500) NOT NULL,
  `first_name` varchar(500) NOT NULL,
  `middle_name` varchar(500) NOT NULL,
  `last_name` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `first_name`, `middle_name`, `last_name`) VALUES
(3, 'loner420', '$2y$10$KJlmPFKwUK1mqXlpeE2T7uh8WKLJ/dRFTdRkIOx7Tq4/6K5fx28rG', 'Timothy', 'Aninias', 'Poloan');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `history`
--
ALTER TABLE `history`
  ADD PRIMARY KEY (`HistoryID`);

--
-- Indexes for table `historyimages`
--
ALTER TABLE `historyimages`
  ADD PRIMARY KEY (`ImageID`),
  ADD KEY `HistoryID` (`HistoryID`);

--
-- Indexes for table `historyparts`
--
ALTER TABLE `historyparts`
  ADD PRIMARY KEY (`PartID`),
  ADD KEY `HistoryID` (`HistoryID`);

--
-- Indexes for table `hitsongs`
--
ALTER TABLE `hitsongs`
  ADD PRIMARY KEY (`SongID`);

--
-- Indexes for table `mainpage`
--
ALTER TABLE `mainpage`
  ADD PRIMARY KEY (`MainPageID`);

--
-- Indexes for table `mainpageimages`
--
ALTER TABLE `mainpageimages`
  ADD PRIMARY KEY (`ImageID`),
  ADD KEY `MainPageID` (`MainPageID`);

--
-- Indexes for table `memberimages`
--
ALTER TABLE `memberimages`
  ADD PRIMARY KEY (`ImageID`),
  ADD KEY `MemberID` (`MemberID`);

--
-- Indexes for table `memberroles`
--
ALTER TABLE `memberroles`
  ADD PRIMARY KEY (`RoleID`),
  ADD KEY `MemberID` (`MemberID`);

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`MemberID`);

--
-- Indexes for table `songimages`
--
ALTER TABLE `songimages`
  ADD PRIMARY KEY (`ImageID`),
  ADD KEY `SongID` (`SongID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `history`
--
ALTER TABLE `history`
  MODIFY `HistoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `historyimages`
--
ALTER TABLE `historyimages`
  MODIFY `ImageID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `historyparts`
--
ALTER TABLE `historyparts`
  MODIFY `PartID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `hitsongs`
--
ALTER TABLE `hitsongs`
  MODIFY `SongID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `mainpage`
--
ALTER TABLE `mainpage`
  MODIFY `MainPageID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `mainpageimages`
--
ALTER TABLE `mainpageimages`
  MODIFY `ImageID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `memberimages`
--
ALTER TABLE `memberimages`
  MODIFY `ImageID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `memberroles`
--
ALTER TABLE `memberroles`
  MODIFY `RoleID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `members`
--
ALTER TABLE `members`
  MODIFY `MemberID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `songimages`
--
ALTER TABLE `songimages`
  MODIFY `ImageID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `historyimages`
--
ALTER TABLE `historyimages`
  ADD CONSTRAINT `historyimages_ibfk_1` FOREIGN KEY (`HistoryID`) REFERENCES `history` (`HistoryID`);

--
-- Constraints for table `historyparts`
--
ALTER TABLE `historyparts`
  ADD CONSTRAINT `historyparts_ibfk_1` FOREIGN KEY (`HistoryID`) REFERENCES `history` (`HistoryID`);

--
-- Constraints for table `mainpageimages`
--
ALTER TABLE `mainpageimages`
  ADD CONSTRAINT `mainpageimages_ibfk_1` FOREIGN KEY (`MainPageID`) REFERENCES `mainpage` (`MainPageID`);

--
-- Constraints for table `memberimages`
--
ALTER TABLE `memberimages`
  ADD CONSTRAINT `memberimages_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `members` (`MemberID`);

--
-- Constraints for table `memberroles`
--
ALTER TABLE `memberroles`
  ADD CONSTRAINT `memberroles_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `members` (`MemberID`);

--
-- Constraints for table `songimages`
--
ALTER TABLE `songimages`
  ADD CONSTRAINT `songimages_ibfk_1` FOREIGN KEY (`SongID`) REFERENCES `hitsongs` (`SongID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
