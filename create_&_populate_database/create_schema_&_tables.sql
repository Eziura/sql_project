CREATE SCHEMA `devcamp_project`;
USE devcamp_project;
CREATE TABLE `devcamp_project`.`students` (
  `students_id` INT NOT NULL AUTO_INCREMENT,
  `students_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`students_id`),
  UNIQUE INDEX `students_id_UNIQUE` (`students_id` ASC) VISIBLE);

CREATE TABLE `devcamp_project`.`professors` (
  `professors_id` INT NOT NULL AUTO_INCREMENT,
  `professors_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`professors_id`),
  UNIQUE INDEX `professors_id_UNIQUE` (`professors_id` ASC) VISIBLE);

CREATE TABLE `devcamp_project`.`courses` (
  `courses_id` INT NOT NULL AUTO_INCREMENT,
  `courses_name` VARCHAR(45) NOT NULL,
  `courses_professors_id` INT NOT NULL,
  PRIMARY KEY (`courses_id`),
  UNIQUE INDEX `courses_id_UNIQUE` (`courses_id` ASC) VISIBLE,
  INDEX `courses_professors_id_idx` (`courses_professors_id` ASC) VISIBLE,
  CONSTRAINT `courses_professors_id`
    FOREIGN KEY (`courses_professors_id`)
    REFERENCES `devcamp_project`.`professors` (`professors_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

CREATE TABLE `devcamp_project`.`grades` (
  `grades_id` INT NOT NULL AUTO_INCREMENT,
  `grades_score` INT NOT NULL,
  `grades_courses_id` INT NOT NULL,
  `grades_students_id` INT NOT NULL,
  PRIMARY KEY (`grades_id`),
  UNIQUE INDEX `grades_id_UNIQUE` (`grades_id` ASC) VISIBLE,
  INDEX `grades_courses_id_idx` (`grades_courses_id` ASC) VISIBLE,
  INDEX `grades_students_id_idx` (`grades_students_id` ASC) VISIBLE,
  CONSTRAINT `grades_courses_id`
    FOREIGN KEY (`grades_courses_id`)
    REFERENCES `devcamp_project`.`courses` (`courses_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `grades_students_id`
    FOREIGN KEY (`grades_students_id`)
    REFERENCES `devcamp_project`.`students` (`students_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
