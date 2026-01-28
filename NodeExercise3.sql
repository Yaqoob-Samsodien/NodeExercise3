-- Question 2-- 

CREATE DATABASE `shopleft_database`;
USE `shopleft_database` ;

CREATE TABLE `shopleft_database`.`user` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `email` VARCHAR(255) NOT NULL,
  `first_name` VARCHAR(45) NOT NULL,
  `last_name` VARCHAR(45) NOT NULL,
  `password` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id`));

CREATE TABLE `shopleft_database`.`products` (
  `product_code` VARCHAR(40) NOT NULL,
  `product_name` VARCHAR(45) NOT NULL,
  `product_price` DECIMAL(5,2) NOT NULL,
  `product_quantity` INT NOT NULL,
  PRIMARY KEY (`product_code`));


-- Question 3--
INSERT INTO `shopleft_database`.`user` (`id`, `email`, `first_name`, `last_name`, `password`) VALUES ('1', 'matthew@lifechoices.co.za', 'Matthew ', 'Brown', 'matthewbrown');

INSERT INTO `shopleft_database`.`products` (`product_code`, `product_name`, `product_price`, `product_quantity`) VALUES ('baro1', 'Bar One', '9.99', '20');
INSERT INTO `shopleft_database`.`products` (`product_code`, `product_name`, `product_price`, `product_quantity`) VALUES ('hand1', 'Handy Andy', '19.00', '5');
INSERT INTO `shopleft_database`.`products` (`product_code`, `product_name`, `product_price`, `product_quantity`) VALUES ('pota1', 'Potatoes', '38.99', '10');


--  Question 4--
INSERT INTO `shopleft_database`.`user` (`id`, `email`, `first_name`, `last_name`, `password`) VALUES ('2', 'yaqoobsamsodien@yes.co.za', 'Yaqoob', 'Samsodien', 'samsodienYaqoob');

INSERT INTO `shopleft_database`.`products` (`product_code`, `product_name`, `product_price`, `product_quantity`) VALUES ('Sterr1', 'Sterri Stumpie', '20.99', '15');
INSERT INTO `shopleft_database`.`products` (`product_code`, `product_name`, `product_price`, `product_quantity`) VALUES ('carro1', 'Carrots', '21.99', '25');
INSERT INTO `shopleft_database`.`products` (`product_code`, `product_name`, `product_price`, `product_quantity`) VALUES ('1ays', 'Lays', '22.00', '30');

