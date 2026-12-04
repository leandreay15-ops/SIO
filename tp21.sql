-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : ven. 04 déc. 2026 à 08:31
-- Version du serveur : 8.0.44
-- Version de PHP : 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `tp21`
--

-- --------------------------------------------------------

--
-- Structure de la table `adherents`
--

CREATE TABLE `adherents` (
  `id_adherent` int NOT NULL,
  `nom` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `prenom` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `telephone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ville` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `date_inscription` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `adherents`
--

INSERT INTO `adherents` (`id_adherent`, `nom`, `prenom`, `email`, `telephone`, `ville`, `date_inscription`) VALUES
(1, 'Lefebvre', 'Camille', 'c.lefebvre@exemple.fr', '0601020304', 'Paris', '2025-09-15'),
(2, 'Moreau', 'Thomas', 't.moreau@exemple.fr', '0611223344', 'Versailles', '2025-10-02'),
(3, 'Girard', 'Inès', 'i.girard@exemple.fr', '0622334455', 'Nanterre', '2026-01-12'),
(4, 'Roux', 'Nathan', 'n.roux@exemple.fr', '0677889900', 'Saint-Denis', '2026-03-08'),
(5, 'Fontaine', 'Léa', 'l.fontaine@exemple.fr', '0644556677', 'Évry', '2026-05-21'),
(6, 'Perrin', 'Hugo', 'h.perrin@exemple.fr', '0655667788', 'Paris', '2026-09-30');

-- --------------------------------------------------------

--
-- Structure de la table `auteurs`
--

CREATE TABLE `auteurs` (
  `id_auteur` int NOT NULL,
  `nom` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `prenom` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `nationalite` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `date_naissance` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `auteurs`
--

INSERT INTO `auteurs` (`id_auteur`, `nom`, `prenom`, `nationalite`, `date_naissance`) VALUES
(1, 'Hugo', 'Victor', 'française', '1802-02-26'),
(2, 'Camus', 'Albert', 'française', '1913-11-07'),
(3, 'Duras', 'Marguerite', 'française', '1914-04-04'),
(4, 'Verne', 'Jules', 'française', '1828-02-08'),
(5, 'Saint-Exupéry', 'Antoine de', 'française', '1900-06-29'),
(6, 'Zola', 'Émile', 'française', '1840-04-02');

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id_categorie` int NOT NULL,
  `libelle` varchar(40) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id_categorie`, `libelle`) VALUES
(3, 'Aventure'),
(4, 'Jeunesse'),
(1, 'Roman classique'),
(2, 'Roman contemporain');

-- --------------------------------------------------------

--
-- Structure de la table `emprunts`
--

CREATE TABLE `emprunts` (
  `id_emprunt` int NOT NULL,
  `id_livre` int NOT NULL,
  `id_adherent` int NOT NULL,
  `date_emprunt` date NOT NULL,
  `date_retour_prevue` date NOT NULL,
  `date_retour_effective` date DEFAULT NULL
) ;

--
-- Déchargement des données de la table `emprunts`
--

INSERT INTO `emprunts` (`id_emprunt`, `id_livre`, `id_adherent`, `date_emprunt`, `date_retour_prevue`, `date_retour_effective`) VALUES
(1, 1, 1, '2026-09-01', '2026-09-22', '2026-09-20'),
(2, 3, 2, '2026-09-05', '2026-09-26', '2026-09-30'),
(3, 8, 3, '2026-09-12', '2026-10-03', '2026-10-01'),
(4, 6, 1, '2026-10-05', '2026-10-26', '2026-10-24'),
(5, 4, 4, '2026-10-10', '2026-10-31', '2026-11-08'),
(6, 5, 5, '2026-10-18', '2026-11-08', '2026-11-05'),
(7, 8, 2, '2026-11-02', '2026-11-23', '2026-11-20'),
(8, 9, 3, '2026-11-10', '2026-12-01', '2026-12-02'),
(9, 3, 6, '2026-11-15', '2026-12-06', NULL),
(10, 7, 1, '2026-11-20', '2026-12-11', NULL),
(11, 10, 5, '2026-11-25', '2026-12-16', NULL),
(12, 2, 4, '2026-11-28', '2026-12-19', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `livres`
--

CREATE TABLE `livres` (
  `id_livre` int NOT NULL,
  `isbn` varchar(17) COLLATE utf8mb4_general_ci NOT NULL,
  `titre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `annee_publication` smallint DEFAULT NULL,
  `nombre_pages` smallint DEFAULT NULL,
  `nombre_exemplaires` tinyint NOT NULL DEFAULT '1',
  `id_auteur` int NOT NULL,
  `id_categorie` int DEFAULT NULL
) ;

--
-- Déchargement des données de la table `livres`
--

INSERT INTO `livres` (`id_livre`, `isbn`, `titre`, `annee_publication`, `nombre_pages`, `nombre_exemplaires`, `id_auteur`, `id_categorie`) VALUES
(1, '978-2-0000-0001-1', 'Les Misérables', 1862, 1488, 3, 1, 1),
(2, '978-2-0000-0002-8', 'Notre-Dame de Paris', 1831, 640, 2, 1, 1),
(3, '978-2-0000-0003-5', 'L\'Étranger', 1942, 186, 4, 2, 2),
(4, '978-2-0000-0004-2', 'La Peste', 1947, 336, 2, 2, 2),
(5, '978-2-0000-0005-9', 'L\'Amant', 1984, 142, 2, 3, 2),
(6, '978-2-0000-0006-6', 'Vingt mille lieues sous les mers', 1870, 560, 2, 4, 3),
(7, '978-2-0000-0007-3', 'Le Tour du monde en quatre-vingts jours', 1872, 320, 3, 4, 3),
(8, '978-2-0000-0008-0', 'Le Petit Prince', 1943, 96, 5, 5, 4),
(9, '978-2-0000-0009-7', 'Germinal', 1885, 592, 2, 6, 1),
(10, '978-2-0000-0010-3', 'L\'Assommoir', 1877, 544, 1, 6, 1);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req1`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req1` (
`annee_publication` smallint
,`id_auteur` int
,`id_categorie` int
,`id_livre` int
,`isbn` varchar(17)
,`nombre_exemplaires` tinyint
,`nombre_pages` smallint
,`titre` varchar(100)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req2`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req2` (
`annee` smallint
,`titre_livre` varchar(100)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req3`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req3` (
`annee` smallint
,`titre_livre` varchar(100)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req4`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req4` (
`annee` smallint
,`titre_livre` varchar(100)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req5`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req5` (
`annee` smallint
,`titre_livre` varchar(100)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req6`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req6` (
`annee_plus_ancienne` smallint
,`nb_titres` bigint
,`total_exemplaires` decimal(25,0)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req7`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req7` (
`date_emprunt` date
,`date_retour_prevue` date
,`id_emprunt` int
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req8`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req8` (
`nom` varchar(50)
,`prenom` varchar(50)
,`titre` varchar(100)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `req9`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `req9` (
`date_inscription` date
,`email` varchar(100)
,`id_adherent` int
,`nom` varchar(50)
,`prenom` varchar(50)
,`telephone` varchar(20)
,`ville` varchar(50)
);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `adherents`
--
ALTER TABLE `adherents`
  ADD PRIMARY KEY (`id_adherent`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `auteurs`
--
ALTER TABLE `auteurs`
  ADD PRIMARY KEY (`id_auteur`);

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id_categorie`),
  ADD UNIQUE KEY `libelle` (`libelle`);

--
-- Index pour la table `emprunts`
--
ALTER TABLE `emprunts`
  ADD PRIMARY KEY (`id_emprunt`),
  ADD KEY `id_livre` (`id_livre`),
  ADD KEY `id_adherent` (`id_adherent`);

--
-- Index pour la table `livres`
--
ALTER TABLE `livres`
  ADD PRIMARY KEY (`id_livre`),
  ADD UNIQUE KEY `isbn` (`isbn`),
  ADD KEY `id_auteur` (`id_auteur`),
  ADD KEY `id_categorie` (`id_categorie`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `adherents`
--
ALTER TABLE `adherents`
  MODIFY `id_adherent` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `auteurs`
--
ALTER TABLE `auteurs`
  MODIFY `id_auteur` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id_categorie` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `emprunts`
--
ALTER TABLE `emprunts`
  MODIFY `id_emprunt` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `livres`
--
ALTER TABLE `livres`
  MODIFY `id_livre` int NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Structure de la vue `req1`
--
DROP TABLE IF EXISTS `req1`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req1`  AS SELECT `livres`.`id_livre` AS `id_livre`, `livres`.`isbn` AS `isbn`, `livres`.`titre` AS `titre`, `livres`.`annee_publication` AS `annee_publication`, `livres`.`nombre_pages` AS `nombre_pages`, `livres`.`nombre_exemplaires` AS `nombre_exemplaires`, `livres`.`id_auteur` AS `id_auteur`, `livres`.`id_categorie` AS `id_categorie` FROM `livres` ;

-- --------------------------------------------------------

--
-- Structure de la vue `req2`
--
DROP TABLE IF EXISTS `req2`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req2`  AS SELECT `livres`.`titre` AS `titre_livre`, `livres`.`annee_publication` AS `annee` FROM `livres` ;

-- --------------------------------------------------------

--
-- Structure de la vue `req3`
--
DROP TABLE IF EXISTS `req3`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req3`  AS SELECT `livres`.`titre` AS `titre_livre`, `livres`.`annee_publication` AS `annee` FROM `livres` ;

-- --------------------------------------------------------

--
-- Structure de la vue `req4`
--
DROP TABLE IF EXISTS `req4`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req4`  AS SELECT `livres`.`titre` AS `titre_livre`, `livres`.`annee_publication` AS `annee` FROM `livres` ;

-- --------------------------------------------------------

--
-- Structure de la vue `req5`
--
DROP TABLE IF EXISTS `req5`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req5`  AS SELECT `livres`.`titre` AS `titre_livre`, `livres`.`annee_publication` AS `annee` FROM `livres` ;

-- --------------------------------------------------------

--
-- Structure de la vue `req6`
--
DROP TABLE IF EXISTS `req6`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req6`  AS SELECT count(0) AS `nb_titres`, sum(`livres`.`nombre_exemplaires`) AS `total_exemplaires`, min(`livres`.`annee_publication`) AS `annee_plus_ancienne` FROM `livres` ;

-- --------------------------------------------------------

--
-- Structure de la vue `req7`
--
DROP TABLE IF EXISTS `req7`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req7`  AS SELECT `emprunts`.`id_emprunt` AS `id_emprunt`, `emprunts`.`date_emprunt` AS `date_emprunt`, `emprunts`.`date_retour_prevue` AS `date_retour_prevue` FROM `emprunts` WHERE (`emprunts`.`date_retour_effective` is null) ;

-- --------------------------------------------------------

--
-- Structure de la vue `req8`
--
DROP TABLE IF EXISTS `req8`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req8`  AS SELECT `l`.`titre` AS `titre`, `a`.`nom` AS `nom`, `a`.`prenom` AS `prenom` FROM (`livres` `l` join `auteurs` `a` on((`l`.`id_auteur` = `a`.`id_auteur`))) ORDER BY `a`.`nom` ASC, `l`.`titre` ASC ;

-- --------------------------------------------------------

--
-- Structure de la vue `req9`
--
DROP TABLE IF EXISTS `req9`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `req9`  AS SELECT `adherents`.`id_adherent` AS `id_adherent`, `adherents`.`nom` AS `nom`, `adherents`.`prenom` AS `prenom`, `adherents`.`email` AS `email`, `adherents`.`telephone` AS `telephone`, `adherents`.`ville` AS `ville`, `adherents`.`date_inscription` AS `date_inscription` FROM `adherents` WHERE (`adherents`.`email` = 'j.martin@exemple.fr') ;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `emprunts`
--
ALTER TABLE `emprunts`
  ADD CONSTRAINT `emprunts_ibfk_1` FOREIGN KEY (`id_livre`) REFERENCES `livres` (`id_livre`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `emprunts_ibfk_2` FOREIGN KEY (`id_adherent`) REFERENCES `adherents` (`id_adherent`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Contraintes pour la table `livres`
--
ALTER TABLE `livres`
  ADD CONSTRAINT `livres_ibfk_1` FOREIGN KEY (`id_auteur`) REFERENCES `auteurs` (`id_auteur`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `livres_ibfk_2` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id_categorie`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
