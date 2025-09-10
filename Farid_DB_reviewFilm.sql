-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema review_film
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema review_film
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `review_film` DEFAULT CHARACTER SET utf8 ;
USE `review_film` ;

-- -----------------------------------------------------
-- Table `review_film`.`profil`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`profil` (
  `id` VARCHAR(50) NOT NULL,
  `age` INT NULL,
  `address` VARCHAR(45) NULL,
  `biodata` VARCHAR(45) NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `review_film`.`review`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`review` (
  `id` VARCHAR(50) NOT NULL,
  `critics` VARCHAR(45) NULL,
  `rating` VARCHAR(45) NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `review_film`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`user` (
  `id` VARCHAR(50) NOT NULL,
  `password` VARCHAR(45) NULL,
  `username` VARCHAR(45) NULL,
  `email` VARCHAR(45) NULL,
  `profil_id` VARCHAR(50) NOT NULL,
  `review_id` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_user_profil_idx` (`profil_id` ASC) VISIBLE,
  INDEX `fk_user_review1_idx` (`review_id` ASC) VISIBLE,
  CONSTRAINT `fk_user_profil`
    FOREIGN KEY (`profil_id`)
    REFERENCES `review_film`.`profil` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_user_review1`
    FOREIGN KEY (`review_id`)
    REFERENCES `review_film`.`review` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `review_film`.`genre`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`genre` (
  `id` VARCHAR(50) NOT NULL,
  `name` VARCHAR(45) NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `review_film`.`movie`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`movie` (
  `id` VARCHAR(50) NOT NULL,
  `title` VARCHAR(45) NULL,
  `summary` VARCHAR(45) NULL,
  `year` DATE NULL,
  `poster` VARCHAR(45) NULL,
  `review_id` VARCHAR(50) NOT NULL,
  `genre_id` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_movie_review1_idx` (`review_id` ASC) VISIBLE,
  INDEX `fk_movie_genre1_idx` (`genre_id` ASC) VISIBLE,
  CONSTRAINT `fk_movie_review1`
    FOREIGN KEY (`review_id`)
    REFERENCES `review_film`.`review` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_movie_genre1`
    FOREIGN KEY (`genre_id`)
    REFERENCES `review_film`.`genre` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `review_film`.`cast`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`cast` (
  `id` VARCHAR(50) NOT NULL,
  `age` INT NULL,
  `name` VARCHAR(45) NULL,
  `biodata` VARCHAR(45) NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `review_film`.`role`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`role` (
  `id` VARCHAR(50) NOT NULL,
  `name` VARCHAR(45) NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `review_film`.`peran`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `review_film`.`peran` (
  `cast_id` VARCHAR(50) NOT NULL,
  `movie_id` VARCHAR(50) NOT NULL,
  `role_id` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`cast_id`, `movie_id`, `role_id`),
  INDEX `fk_cast_has_movie_movie1_idx` (`movie_id` ASC) VISIBLE,
  INDEX `fk_cast_has_movie_cast1_idx` (`cast_id` ASC) VISIBLE,
  INDEX `fk_cast_has_movie_role1_idx` (`role_id` ASC) VISIBLE,
  CONSTRAINT `fk_cast_has_movie_cast1`
    FOREIGN KEY (`cast_id`)
    REFERENCES `review_film`.`cast` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_cast_has_movie_movie1`
    FOREIGN KEY (`movie_id`)
    REFERENCES `review_film`.`movie` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_cast_has_movie_role1`
    FOREIGN KEY (`role_id`)
    REFERENCES `review_film`.`role` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
