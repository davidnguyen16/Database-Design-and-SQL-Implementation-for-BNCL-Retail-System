-- use your unit code followed by your group ID. 
-- For example, if you are enrolled in COMP2350, and your group ID is G09
-- then, replace XXX with COMP2350_G09
-- CREATE DATABASE COMP2350_TeamD; 
-- USE COMP2350_TeamD;

-- User table 
CREATE TABLE User (
    userID INT PRIMARY KEY AUTO_INCREMENT,
    userName VARCHAR(50),
    email VARCHAR(30) UNIQUE,
    userPassword VARCHAR(20),
    phone VARCHAR(15),	-- "61 412 345 678" or "0 412 345 678" or "02 1234 5678" or "61 2 1234 5678"
    loyaltyPoints INT DEFAULT 0,
    isMember BOOLEAN DEFAULT FALSE,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- User addresses table
CREATE TABLE UserAddress (
	addressID INT PRIMARY KEY AUTO_INCREMENT,
    userID INT,
    addressLabel VARCHAR(10),        -- e.g., 'Home', 'Office', etc
    streetAddress VARCHAR(30),
    city VARCHAR(30),
    state VARCHAR(3),
    postcode VARCHAR(4),
    isPrimary BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (userID) REFERENCES User(userID)
);

-- Product table 
CREATE TABLE Product (
    productID INT PRIMARY KEY AUTO_INCREMENT,
    productName VARCHAR(50),
    productDescription TEXT,
	category VARCHAR(50),
    price DECIMAL(7, 2),
    stockQuantity INT,
    isClearance BOOLEAN DEFAULT FALSE
);

-- Customer Order table 
CREATE TABLE CusOrder (
    orderID INT PRIMARY KEY AUTO_INCREMENT,
    userID INT,
    totalAmount DECIMAL(10,2),
    orderStatus ENUM('Processing','Delivered','Cancelled','Returned'), 	-- Delivered, Cancelled, Processing, or Returned
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userID) REFERENCES User(userID)
);

-- Order items for the customer orders 
CREATE TABLE OrderItem (
    orderItemID INT PRIMARY KEY AUTO_INCREMENT,
    orderID INT,
    productID INT,
    quantity INT,
    priceAtPurchase DECIMAL(7, 2),
    FOREIGN KEY (orderID) REFERENCES CusOrder(orderID),
    FOREIGN KEY (productID) REFERENCES Product(productID)
);

-- Payment method 
CREATE TABLE PaymentMethod (
    paymentMethodID INT PRIMARY KEY AUTO_INCREMENT,
    methodName VARCHAR(20), -- e.g., Debit/Credit Card, Gift Card, PayPal, Afterpay, Points + Pay
    description VARCHAR(30)
);

-- Payment 
CREATE TABLE Payment (
    paymentID INT PRIMARY KEY AUTO_INCREMENT,
    orderID INT,
    paymentMethodID INT,
    amountPaid DECIMAL(10,2),
    paymentDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    paymentStatus VARCHAR(50),
    FOREIGN KEY (orderID) REFERENCES CusOrder(orderID),
    FOREIGN KEY (paymentMethodID) REFERENCES PaymentMethod(paymentMethodID)
);

-- Gift card
CREATE TABLE GiftCard (
    giftCardCode VARCHAR(20) PRIMARY KEY,
    userID INT,
    balance DECIMAL(6, 2) CHECK (balance <= 1000.00),	
    isActive BOOLEAN DEFAULT TRUE,
    expirationDate DATE,	
    FOREIGN KEY (userID) REFERENCES User(userID)
);

-- Tracking Loyalty points earned and spent
CREATE TABLE LoyaltyTransaction (
    transactionID INT PRIMARY KEY AUTO_INCREMENT,
    userID INT,
    orderID INT,
    pointsEarned INT DEFAULT 0,
    pointsSpent INT DEFAULT 0,
    transactionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userID) REFERENCES User(userID),
    FOREIGN KEY (orderID) REFERENCES CusOrder(orderID)
);

-- Tracking Afterpay payments 
CREATE TABLE Afterpay (
    afterpayID INT PRIMARY KEY AUTO_INCREMENT,
    paymentID INT,
    numberOfInstallments INT,
    installmentAmount DECIMAL(10,2),
    FOREIGN KEY (paymentID) REFERENCES Payment(paymentID)
);

-- Track return items 
CREATE TABLE ReturnedItem (
    returnID INT PRIMARY KEY AUTO_INCREMENT,
    orderItemID INT,
    returnReason VARCHAR(255),
    requestedAt TIMESTAMP,															
    returnStatus VARCHAR(50) DEFAULT 'Pending',	-- Pending, Accepted, Declined
    decisionDate TIMESTAMP NULL DEFAULT NULL,
    refundAmount DECIMAL(7, 2),
    FOREIGN KEY (orderItemID) REFERENCES OrderItem(orderItemID)
);

-- Tracking Refunds processed. It might work for trigger example 
CREATE TABLE Refund (
    refundID INT PRIMARY KEY AUTO_INCREMENT,
    returnID INT,
    refundMethod VARCHAR(20),
    refundAmount DECIMAL(10, 2),
    processedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (returnID) REFERENCES ReturnedItem(returnID)
);


INSERT INTO User (userName, email, userPassword, phone, loyaltyPoints, isMember)
VALUES
('Chris Evans', 'chris.evans@gmail.com', 'Kf9$zX1qLp!2', '0412 345 678', 1050, TRUE),
('Scarlett Johansson', 'scarlett.johansson@yahoo.com', 'Rq#8mBn6!xV$', '0412 345 679', 640, FALSE), 
('Tom Holland', 'tom.holland@gmail.com', 'Xp3&Kn@!84Zv', '0412 345 680', 780, TRUE),
('Robert Downey Jr.', 'robert.downeyjr@outlook.com', 'Ws8$Qn@5XpL3', '0412 345 681', 480, FALSE), 
('Chris Hemsworth', 'chris.hemsworth@yahoo.com', 'Nm@62Pv#qR7!', '0412 345 682', 1372, TRUE),
('Elizabeth Olsen', 'elizabeth.olsen@gmail.com', 'Jq@4KvM#7xWe', '0412 345 683', 903, FALSE), 
('Paul Bettany', 'paul.bettany@gmail.com', 'Lp!98NzqAx#7', '0412 345 684', 777, FALSE), 
('Sebastian Stan', 'sebastian.stan@yahoo.com', 'Kr#2qAx1!Lm$', '0412 345 685', 580, TRUE),
('Jeremy Renner', 'jeremy.renner@outlook.com', 'Af!34Vz#Pq6L', '0412 345 686', 1290, TRUE),
('Mark Ruffalo', 'mark.ruffalo@gmail.com', 'Lt!83VqNz@4p', '0412 345 687', 410, TRUE),
('Benedict Cumberbatch', 'benedict.cumberbatch@gmail.com', 'Hq3#TpVz8@Lm', '0412 345 688', 1120, TRUE),
('Tom Hiddleston', 'tom.hiddleston@yahoo.com', 'Nk@93Px#Vm1Q', '0412 345 689', 550, FALSE), 
('Chadwick Boseman', 'chadwick.boseman@outlook.com', 'Vq!41LmNz@87', '0412 345 690', 130, TRUE),
('Brie Larson', 'brie.larson@gmail.com', 'Jp#7VzNqLm$52', '0412 345 691', 860, FALSE), 
('Chris Pratt', 'chris.pratt@yahoo.com', 'Mn4#XtQpVz!8', '0412 345 692', 950, TRUE),
('Elizabeth Banks', 'elizabeth.banks@gmail.com', 'Lt!QnX3Pz@9w', '0412 345 693', 720, FALSE), 
('Paul Rudd', 'paul.rudd@outlook.com', 'Gp!7VzXqLm#2', '0412 345 694', 680, TRUE),
('Evangeline Lilly', 'evangeline.lilly@yahoo.com', 'Hq#4PmVzN!82', '0412 345 695', 560, FALSE), 
('Anthony Mackie', 'anthony.mackie@gmail.com', 'Nk!9VzLp@Xm3', '0412 345 696', 1020, TRUE),
('Zoe Saldana', 'zoe.saldana@gmail.com', 'Vr!31LmXq#Np', '0412 345 697', 430, FALSE) ;

INSERT INTO UserAddress (userID, addressLabel, streetAddress, city, state, postcode, isPrimary) VALUES 
(1, 'Home', '12 Victoria Street', 'Parramatta', 'NSW', 2150 , TRUE),
(2, 'Office', '8 George Street', 'Melbourne', 'VIC', 3000   , FALSE),
(3, 'Locker', '5 Victoria Street', 'Hawthorn', 'VIC', 3122  , TRUE),
(4, 'Home', '102 Victoria Street', 'St Kilda', 'VIC', 3182  , FALSE),
(5, 'Office', '1 George Street', 'Darlinghurst', 'NSW', 2010, TRUE),
(6, 'Locker', '28 Collins Street', 'Northmead', 'NSW', 2152 , FALSE),
(7, 'Home', '120 George Street', 'Brisbane', 'QLD', 4000    , TRUE),
(8, 'Office', '33 Collins Street', 'Hobart', 'TAS', 7000    , TRUE),
(9, 'Locker', '42 George Street', 'Sydney', 'NSW', 2000     , TRUE),
(10, 'Home', '29 George Street', 'Dutton Park', 'QLD', 4102 , FALSE),
(11, 'Office', '6 Victoria Street', 'Fitzroy', 'VIC', 3065  , TRUE),
(12, 'Locker', '24 George Street', 'Carlton', 'VIC', 3053   , FALSE),
(13, 'Home', '11 Collins Street', 'Newtown', 'NSW', 2042    , TRUE),
(14, 'Office', '8 Victoria Street', 'Footscray', 'VIC', 3011, FALSE),
(15, 'Locker', '15 Victoria Street', 'Richmond', 'VIC', 3121, TRUE),
(16, 'Home', '20 George Street', 'Geelong', 'VIC', 3220     , FALSE),
(17, 'Office', '7 Collins Street', 'Bendigo', 'VIC', 3550   , TRUE),
(18, 'Locker', '30 Victoria Street', 'Ballarat', 'VIC', 3350, TRUE),
(19, 'Home', '22 George Street', 'Shepparton', 'VIC', 3630  , TRUE),
(20, 'Office', '14 Collins Street', 'Mildura', 'VIC', 3500  , TRUE);

INSERT INTO Product (productName, productDescription, category,
                      price, stockQuantity, isClearance)
VALUES
('Wireless Headphones'       , 'Noise-cancelling over-ear headphones' , 'Electronics'     , 299.99,  50, FALSE),
('Smartwatch'                , 'Fitness tracking & notification watch', 'Electronics'     , 199.99,  75, FALSE),
('Cotton T-Shirt'            , '100 % organic cotton t-shirt'         , 'Clothing'        ,  29.95, 200, FALSE),
('Yoga Mat'                  , 'Non-slip eco-friendly yoga mat'       , 'Sports'          ,  49.90, 120, FALSE),
('Stainless Steel Water Bottle','Insulated 750 ml bottle'            , 'Home & Kitchen'  ,  24.50, 150, FALSE),
('Espresso Coffee Machine'   , '15-bar pump pressure machine'         , 'Home & Kitchen'  , 349.00,  20, FALSE),
('Running Shoes'             , 'Lightweight road-running trainers'    , 'Sports'          , 149.00,  80, FALSE),
('Facial Moisturiser'        , 'Hydrating daily moisturiser 50 ml'    , 'Beauty'          ,  39.95,  90, FALSE),
('Bluetooth Speaker'         , 'Portable waterproof speaker'          , 'Electronics'     ,  89.00,  60, FALSE),
('Laptop Backpack'           , 'Water-resistant 15-inch backpack'     , 'Clothing'        ,  79.00, 100, FALSE),
('Winter Jacket (Clearance)' , 'Down-fill jacket – last season'       , 'Clothing'        , 129.00,  15, TRUE);


INSERT INTO CusOrder (userID, totalAmount, orderStatus, createdAt)
VALUES
(1 , 348.99, 'Delivered' , '2025-07-20 10:15:00'),
(3 , 238.85, 'Processing', '2025-07-21 14:32:00'),
(5 , 398.90, 'Delivered' , '2025-07-22 11:45:00'),
(7 , 199.99, 'Cancelled' , '2025-07-23 09:10:00'),
(9 , 202.50, 'Delivered' , '2025-07-23 16:05:00'),
(11, 158.90, 'Delivered' , '2025-07-24 13:55:00'),
(13, 188.90, 'Returned'  , '2025-07-25 17:20:00'),
(15, 124.30, 'Delivered' , '2025-07-26 08:40:00'),
(18, 348.99, 'Delivered' , '2025-07-27 12:25:00'),
(20, 119.85, 'Processing', '2025-07-28 18:00:00');


INSERT INTO OrderItem (orderID, productID, quantity, priceAtPurchase)
VALUES

(1 , 1 , 1 , 299.99),
(1 , 5 , 2 ,  24.50),
(2 , 3 , 3 ,  29.95),
(2 , 7 , 1 , 149.00),
(3 , 6 , 1 , 349.00),
(3 , 4 , 1 ,  49.90),
(4 , 2 , 1 , 199.99),
(5 , 9 , 2 ,  89.00),
(5 , 5 , 1 ,  24.50),
(6 ,10 , 1 ,  79.00),
(6 , 8 , 2 ,  39.95),
(7 ,11 , 1 , 129.00),
(7 , 3 , 2 ,  29.95),
(8 , 4 , 2 ,  49.90),
(8 , 5 , 1 ,  24.50),
(9 , 2 , 1 , 199.99),
(9 , 7 , 1 , 149.00),
(10, 8 , 3 ,  39.95);



INSERT INTO PaymentMethod (methodName, description)
VALUES
('Credit Card' , 'Visa / MasterCard'),
('PayPal'      , 'PayPal account' ),
('Gift Card'   , 'Store gift card'),
('Afterpay'    , 'Pay-in-4'       ),
('Points + Pay', 'Loyalty plus card');


INSERT INTO Payment (orderID, paymentMethodID, amountPaid,
                      paymentDate, paymentStatus)
VALUES
(1, 1, 348.99, '2025-07-20 10:16:00', 'Completed'),
(2, 2, 238.85, '2025-07-21 14:33:00', 'Pending'  ),
(3, 4, 398.90, '2025-07-22 11:46:00', 'Approved' ),
(5, 5, 202.50, '2025-07-23 16:06:00', 'Completed'),
(6, 3, 100.00, '2025-07-24 13:56:00', 'Completed'),  
(6, 1,  58.90, '2025-07-24 13:56:30', 'Completed'), 
(7, 1, 188.90, '2025-07-25 17:21:00', 'Completed'),
(8, 1, 124.30, '2025-07-26 08:41:00', 'Completed'),
(9, 4, 348.99, '2025-07-27 12:26:00', 'Approved' ),
(10, 2, 119.85, '2025-07-28 18:01:00', 'Pending' ),
(4, 1, 199.99, '2025-07-23 09:11:00', 'Completed');


INSERT INTO Afterpay (paymentID, numberOfInstallments, installmentAmount)
VALUES
(3, 4,  99.73),  -- 398.90 / 4
(9, 4,  87.25);  -- 348.99 / 4 (rounded)


INSERT INTO GiftCard (giftCardCode, userID, balance, isActive, expirationDate)
VALUES
('GC1001', 11, 100.00, TRUE , '2026-06-30'),
('GC1002',  2,  75.00, TRUE , '2025-12-31'),
('GC1003', 16,   0.00, FALSE, '2024-12-31');


INSERT INTO LoyaltyTransaction (userID, orderID,
                                 pointsEarned, pointsSpent)
VALUES
(1, 1 , 349,   0),  
(5, 3 , 399,   0),  
(9, 5 , 203, 200),  
(11, 6 , 159,   0),  
(15, 8 , 124,   0),  
(18, 9 , 349,   0); 

INSERT INTO ReturnedItem (orderItemID, returnReason, requestedAt,
                          returnStatus, decisionDate, refundAmount)
VALUES
(12, 'Size too large','2025-07-23 12:00:00','Accepted', '2025-07-26 11:55:00', 129.00),
(7 , 'Customer change of mind', '2025-07-26 12:10:00','Declined', '2025-07-28 12:30:00', NULL),
(5 , 'Color is not as expected' , '2025-09-05 10:23:00', 'Accepted' , '2025-09-08 09:30:00' , 349.00),
(6 , 'Size too small','2025-09-06 12:00:00', 'Accepted' , '2025-09-09 12:30:00', 49.90),
(17, 'Customer change of mind', '2025-09-08 12:00:00', 'Pending', NULL, NULL);

-- Corresponding refund record
INSERT INTO Refund (returnID, refundMethod, refundAmount, processedAt)
VALUES
(1, 'Credit Card', 129.00, '2025-07-26 11:55:00'),
(3, 'Afterpay', 349.90, '2025-09-08 09:30:00'),  
(4, 'Afterpay', 49.90, '2025-09-09 12:30:00');  

-- TASK 2: FUCNTIONS
-- 2.1 Calculate Loyalty Points
/*Write a function calcLoyaltyPoints, which returns the number of points earned for a given order. Point calculation is based on “1 point per $1 spent”. */
DELIMITER //
DROP FUNCTION IF EXISTS calcLoyaltyPoints;
CREATE FUNCTION calcLoyaltyPoints(p_orderID INT)
RETURNS INT
DETERMINISTIC
BEGIN
    -- Local variables
    DECLARE v_orderTotal  DECIMAL(10,2);
    DECLARE v_orderStatus ENUM('Processing','Delivered','Cancelled','Returned');
    DECLARE v_paidTotal   DECIMAL(10,2);

    -- Read order total and status for the given order
    SELECT totalAmount, orderStatus
      INTO v_orderTotal, v_orderStatus
      FROM CusOrder
     WHERE orderID = p_orderID;

    -- Only delivered orders are eligible; missing orders return 0
    IF v_orderTotal IS NULL OR v_orderStatus <> 'Delivered' THEN
        RETURN 0;
    END IF;

    -- Sum only eligible payments (Completed/Approved)
    SELECT COALESCE(SUM(amountPaid), 0.00)
      INTO v_paidTotal
      FROM Payment
     WHERE orderID = p_orderID
       AND paymentStatus IN ('Completed','Approved');

    -- Award 1 point per $1 spent (ceiling) only when fully paid
    IF v_paidTotal = v_orderTotal THEN
        RETURN CEIL(v_orderTotal);
    END IF;

    -- Not fully paid: no points
    RETURN 0;
END //
DELIMITER ;


-- 2.2 is Gift Card Valid
/* Write a function called isGiftCardValid, which returns TRUE if the gift card is active and not expired, otherwise FALSE. */
DELIMITER //
DROP FUNCTION IF EXISTS isGiftCardValid;
CREATE FUNCTION isGiftCardValid(p_giftCardCode VARCHAR(20))
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    -- Gift card status fields
    DECLARE v_active BOOLEAN DEFAULT FALSE;
    DECLARE v_exp DATE DEFAULT NULL;

    -- Look up the card by code
    SELECT isActive, expirationDate
      INTO v_active, v_exp
      FROM GiftCard
     WHERE giftCardCode = p_giftCardCode;

    -- Valid if active and not expired (NULL expiry means no expiry)
    IF v_active = TRUE AND (v_exp IS NULL OR v_exp >= CURRENT_DATE()) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END //
DELIMITER ;

-- 2.3 Testing
-- DATA TESTING
	INSERT INTO GiftCard (giftCardCode, userID, balance, isActive, expirationDate) VALUES
	('GC10014', 12, 100.00, TRUE, CURRENT_DATE()),
    ('GC10015', 4, 45.00, FALSE, '2026-05-12'),
    ('GC10016', 3, 35.00, FALSE, '2025-04-12'),
    ('GC1007', 10, 20.00, TRUE, NULL);
    
-- SQL TEST CODE
	-- case 1: Active + future expiry
    SELECT isGiftCardValid('GC1001') as GiftCardStatus; 
    
    -- case 2: Active + expires today
    SELECT isGiftCardValid('GC10014') as GiftCardStatus; 
    
    -- case 3: Active + past expiry
	SELECT isGiftCardValid('GC1003') as GiftCardStatus; 
    
    -- case 4: Inactive + future expiry
	SELECT isGiftCardValid('GC10015') as GiftCardStatus; 
    
    -- case 5: Inactive + past expiry
	SELECT isGiftCardValid('GC10016') as GiftCardStatus; 
    
    -- case 6: Active + no expiry
	SELECT isGiftCardValid('GC1007') as GiftCardStatus;
    
    -- case 7: GiftcardCode not found:
	SELECT isGiftCardValid('GC1009') as GiftCardStatus;
    
    -- case 8: active + 0 balance
	SELECT isGiftCardValid('GC1003') as GiftCardStatus; 

-- Task 3: PROCEDURE
-- 3.2 checkout process automated
DELIMITER //
DROP PROCEDURE IF EXISTS CheckoutOrder;
CREATE PROCEDURE CheckoutOrder(
    IN  p_orderID        INT,
    IN  p_action         VARCHAR(16),
    IN  p_pointsToRedeem INT,
    OUT o_success        BOOLEAN,
    OUT o_message        VARCHAR(255)
)
BEGIN
    -- Working variables
    DECLARE v_action        VARCHAR(16) DEFAULT '';
    DECLARE v_userID        INT;
    DECLARE v_orderTotal    DECIMAL(10,2);
    DECLARE v_status        ENUM('Processing','Delivered','Cancelled','Returned');
    DECLARE v_hasPrimary    INT;
    DECLARE v_paidOK        DECIMAL(10,2);
    DECLARE v_amountDue     DECIMAL(10,2);
    DECLARE v_pointsBal     INT;
    DECLARE v_isMember      BOOLEAN;
    DECLARE v_ptsApplied    INT;
    DECLARE v_pm_points     INT;
    DECLARE v_lock          INT DEFAULT 0;

    -- Normalize action and default outputs
    SET v_action = UPPER(p_action);
    SET o_success = FALSE;
    SET o_message = '';

    -- Start transaction
    START TRANSACTION;

    -- Lock the order header and load core fields
    SELECT userID, totalAmount, orderStatus
      INTO v_userID, v_orderTotal, v_status
      FROM CusOrder
     WHERE orderID = p_orderID
     FOR UPDATE;

    -- Guard: order must exist
    IF v_userID IS NULL THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Order not found';
    END IF;

    -- Checkout path
    IF v_action = 'CHECKOUT' THEN
        -- Guard: only Processing can be checked out
        IF v_status <> 'Processing' THEN
            ROLLBACK;
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Order status must be Processing';
        END IF;

        -- Must have a primary address
        SELECT COUNT(*) INTO v_hasPrimary
          FROM UserAddress
         WHERE userID = v_userID AND isPrimary = TRUE;
        IF v_hasPrimary = 0 THEN
            ROLLBACK;
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No primary address (BR1)';
        END IF;

        -- Lock product rows used by this order
        SELECT COUNT(*) INTO v_lock
          FROM Product p
          JOIN OrderItem oi ON oi.productID = p.productID
         WHERE oi.orderID = p_orderID
         FOR UPDATE;

        -- Precheck stock
        IF EXISTS (
            SELECT 1
              FROM OrderItem oi
              JOIN Product p ON p.productID = oi.productID
             WHERE oi.orderID = p_orderID
               AND oi.quantity > COALESCE(p.stockQuantity,0)
        ) THEN
            ROLLBACK;
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient stock (BR5)';
        END IF;

        -- Load current eligible payments
        SELECT COALESCE(SUM(amountPaid),0.00)
          INTO v_paidOK
          FROM Payment
         WHERE orderID = p_orderID
           AND paymentStatus IN ('Completed','Approved')
         FOR UPDATE;

        SET v_amountDue = v_orderTotal - v_paidOK;

        -- Optional points redemption
        IF COALESCE(p_pointsToRedeem,0) > 0 THEN
            -- Lock user and get points and membership
            SELECT loyaltyPoints, isMember
              INTO v_pointsBal, v_isMember
              FROM User
             WHERE userID = v_userID
             FOR UPDATE;

            -- Basic guards for redemption
            IF v_isMember = FALSE THEN
                ROLLBACK;
                SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='User is not a member';
            END IF;
            IF v_pointsBal <= 0 OR v_amountDue <= 0 THEN
                ROLLBACK;
                SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Nothing to redeem';
            END IF;

            -- Cap the points to apply
            SET v_ptsApplied = p_pointsToRedeem;
            IF v_ptsApplied > v_pointsBal THEN SET v_ptsApplied = v_pointsBal; END IF;
            IF v_ptsApplied > CEIL(v_amountDue) THEN SET v_ptsApplied = CEIL(v_amountDue); END IF;

            IF v_ptsApplied <= 0 THEN
                ROLLBACK;
                SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Nothing to redeem';
            END IF;

            -- Deduct points and log spend
            UPDATE User
               SET loyaltyPoints = loyaltyPoints - v_ptsApplied
             WHERE userID = v_userID;

            INSERT INTO LoyaltyTransaction(userID, orderID, pointsEarned, pointsSpent)
            VALUES (v_userID, p_orderID, 0, v_ptsApplied);

            -- Resolve payment method for points
            SELECT paymentMethodID INTO v_pm_points
              FROM PaymentMethod
             WHERE methodName = 'Points + Pay'
             LIMIT 1;
            IF v_pm_points IS NULL THEN
                ROLLBACK;
                SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Payment method "Points + Pay" missing';
            END IF;

            -- Mirror points as a completed payment
            INSERT INTO Payment(orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
            VALUES (p_orderID, v_pm_points, v_ptsApplied, NOW(), 'Completed');

            -- Refresh totals
            SET v_paidOK    = v_paidOK + v_ptsApplied;
            SET v_amountDue = v_orderTotal - v_paidOK;
        END IF;

        -- Deduct stock for all items in this order
        UPDATE Product p
        JOIN OrderItem oi ON oi.productID = p.productID
           SET p.stockQuantity = p.stockQuantity - oi.quantity
         WHERE oi.orderID = p_orderID;

        -- Final payment equality check
        SELECT COALESCE(SUM(amountPaid),0.00)
          INTO v_paidOK
          FROM Payment
         WHERE orderID = p_orderID
           AND paymentStatus IN ('Completed','Approved')
         FOR UPDATE;

        IF v_paidOK <> v_orderTotal THEN
            ROLLBACK;
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Payment total must equal order total (BR2)';
        END IF;

        -- Success
        SET o_success = TRUE;
        SET o_message = 'Checkout Successful';
        COMMIT;

    -- Cancel path
    ELSEIF v_action = 'CANCEL' THEN
        -- Restore any points previously spent on this order
        SELECT COALESCE(SUM(pointsSpent),0)
          INTO v_ptsApplied
          FROM LoyaltyTransaction
         WHERE orderID = p_orderID
           AND userID  = v_userID
         FOR UPDATE;

        IF v_ptsApplied > 0 THEN
            UPDATE User
               SET loyaltyPoints = loyaltyPoints + v_ptsApplied
             WHERE userID = v_userID;

            INSERT INTO LoyaltyTransaction(userID, orderID, pointsEarned, pointsSpent)
            VALUES (v_userID, p_orderID, v_ptsApplied, 0);
        END IF;

        SET o_success = TRUE;
        SET o_message = 'Cancel Successful';
        COMMIT;

    -- Unknown action
    ELSE
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Unknown action';
    END IF;
END //
DELIMITER ;



-- 3.3 TESTING
	-- case 1: Order not found
CALL CheckoutOrder(22, 'CHECKOUT', 20, @ok, @msg);

	-- case 2: Not Processing
CALL CheckoutOrder(1, 'CHECKOUT', 20, @ok, @msg);

	-- case 3: No primary address in Order
INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (11, 4, 50.00, 'Processing', '2025-10-01 10:00:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (11, 3, 1, 50.00);

CALL CheckoutOrder(11, 'CHECKOUT', 0, @ok, @msg);

	-- case 4: Insufficient stock (BR5)
INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (12, 1, 999.00, 'Processing', '2025-10-01 10:05:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (12, 11, 20, 49.95);

CALL CheckoutOrder(12, 'CHECKOUT', 0, @ok, @msg);

	-- case 5: Lack of Payments
CALL CheckoutOrder(2, 'CHECKOUT', 0, @ok, @msg);

	-- case 6 — Succesful
INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (13, 1, 20.00, 'Processing', '2025-10-01 10:10:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (13, 5, 1, 20.00);

INSERT INTO Payment(orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
VALUES (13, 1, 20.00, '2025-10-01 10:10:30', 'Completed');

CALL CheckoutOrder(13, 'CHECKOUT', 0, @ok, @msg);
SELECT 13 AS orderID, @ok AS CheckOutStatus, @msg AS Message;

	-- case 7: Redeem > balance
INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (14, 13, 200.00, 'Processing', '2025-10-01 10:20:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (14, 3, 4, 50.00);  -- 4 * 50 = 200

INSERT INTO Payment(orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
VALUES (14, 1, 70.00, '2025-10-01 10:20:30', 'Completed');

CALL CheckoutOrder(14, 'CHECKOUT', 500, @ok, @msg);
SELECT 14 AS orderID, @ok AS CheckOutStatus, @msg AS Message;

	-- case 8: Redeem valid (≤ balance and ≤ amountDue)
INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (15, 1, 100.00, 'Processing', '2025-10-01 10:15:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (15, 3, 2, 50.00);

INSERT INTO Payment(orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
VALUES (15, 1, 20.00, '2025-10-01 10:15:30', 'Completed');

CALL CheckoutOrder(15, 'CHECKOUT', 80, @ok, @msg);
SELECT 15 AS orderID, @ok AS CheckOutStatus, @msg AS Message;
	
    -- case 9: Redeem > amountDue
INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (16, 1, 40.00, 'Processing', '2025-10-01 10:25:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (16, 3, 1, 40.00);

CALL CheckoutOrder(16, 'CHECKOUT', 100, @ok, @msg);
SELECT 16 AS orderID, @ok AS CheckOutStatus, @msg AS Message;

	-- case 10: User is not a member
CALL CheckoutOrder(10, 'CHECKOUT', 10, @ok, @msg); 

	-- case 11: Redeem when amountDue = 0
INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (17, 1, 30.00, 'Processing', '2025-10-01 10:30:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (17, 5, 1, 30.00);

INSERT INTO Payment(orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
VALUES (17, 1, 30.00, '2025-10-01 10:30:30', 'Completed'); -- amountDue = 0

CALL CheckoutOrder(17, 'CHECKOUT', 10, @ok, @msg);

	-- case 12: Missing 'Points + Pay' (system config test)
UPDATE PaymentMethod
SET methodName = 'Temp Removed'
WHERE paymentMethodID = 5;

INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
VALUES (18, 1, 25.00, 'Processing', '2025-10-01 10:35:00');

INSERT INTO OrderItem(orderID, productID, quantity, priceAtPurchase)
VALUES (18, 3, 1, 25.00);

CALL CheckoutOrder(18, 'CHECKOUT', 10, @ok, @msg);

UPDATE PaymentMethod
SET methodName = 'Points + Pay'
WHERE paymentMethodID = 5;

	-- case 13: Cancel when redeemed before (refund points)
CALL CheckoutOrder(14, 'CANCEL', 0, @ok, @msg);
SELECT 14 AS orderID, @ok AS CheckOutStatus, @msg AS Message;

	-- case 14: Cancel when NOT redeemed
CALL CheckoutOrder(2, 'CANCEL', 0, @ok, @msg);
SELECT 2 AS orderID, @ok AS CheckOutStatus, @msg AS Message;

	-- case 15: Unknown action
CALL CheckoutOrder(1, 'FOO', 0, @ok, @msg); 

-- TASK 4: TRIGGER
-- 4.2 Trigger Implementation
-- Trigger 1: Refund Processing
DELIMITER //
DROP TRIGGER IF EXISTS RefundProcessing;
CREATE TRIGGER RefundProcessing
AFTER UPDATE ON ReturnedItem
FOR EACH ROW
BEGIN
    -- Local variables for calculations
    DECLARE v_orderID       INT;
    DECLARE v_quantity      INT;
    DECLARE v_price         DECIMAL(10,2);
    DECLARE v_itemTotal     DECIMAL(10,2);
    DECLARE v_priorRefunds  DECIMAL(10,2);
    DECLARE v_requested     DECIMAL(10,2);
    DECLARE v_refundable    DECIMAL(10,2);
    DECLARE v_finalRefund   DECIMAL(10,2);

    -- Only act when a return moves from Pending to Accepted
    IF NEW.returnStatus = 'Accepted' AND OLD.returnStatus = 'Pending' THEN

        -- Prevent duplicate refunds for the same returnID
        IF NOT EXISTS (SELECT 1 FROM Refund WHERE Refund.returnID = NEW.returnID) THEN

            -- Lock and read the related order item (order, qty, unit price)
            SELECT OrderItem.orderID, OrderItem.quantity, OrderItem.priceAtPurchase
              INTO v_orderID, v_quantity, v_price
              FROM OrderItem
             WHERE OrderItem.orderItemID = NEW.orderItemID
             FOR UPDATE;

            -- Safety check: order must exist
            IF v_orderID IS NULL THEN
                SIGNAL SQLSTATE '45000'
                    SET MESSAGE_TEXT = 'Order not found. No Refund';
            END IF;

            -- Total value of the purchased item(s)
            SET v_itemTotal = ROUND(v_price * v_quantity, 2);

            -- Sum of all prior refunds for the same order item (across return records)
            SELECT COALESCE(SUM(Refund.refundAmount), 0)
              INTO v_priorRefunds
              FROM Refund
             WHERE Refund.returnID IN (
                    SELECT ReturnedItem.returnID
                      FROM ReturnedItem
                     WHERE ReturnedItem.orderItemID = NEW.orderItemID
                   );

            -- Requested refund: use provided amount; if NULL, default to full item total
            SET v_requested = COALESCE(NEW.refundAmount, v_itemTotal);

            -- Remaining refundable balance, not below zero
            SET v_refundable = ROUND(v_itemTotal - v_priorRefunds, 2);
            IF v_refundable < 0 THEN
                SET v_refundable = 0;
            END IF;

            -- Final refund cannot exceed the remaining refundable balance
            SET v_finalRefund = v_requested;
            IF v_finalRefund > v_refundable THEN
                SET v_finalRefund = v_refundable;
            END IF;
            IF v_finalRefund < 0 THEN
                SET v_finalRefund = 0;
            END IF;

            -- If nothing is refundable, block the update
            IF v_finalRefund IS NULL OR v_finalRefund <= 0 THEN
                SIGNAL SQLSTATE '45000'
                    SET MESSAGE_TEXT = 'no refundable balance remains.';
            END IF;

            -- Create the refund record
            INSERT INTO Refund (returnID, refundMethod, refundAmount, processedAt)
            VALUES (NEW.returnID, 'Credit Card', v_finalRefund, NOW());

            -- Mark the order as Returned
            UPDATE CusOrder
               SET CusOrder.orderStatus = 'Returned'
             WHERE CusOrder.orderID = v_orderID;

        END IF; 
    END IF; 
END //
DELIMITER ;

-- Trigger 2: Loyalty Points Adjustment
DELIMITER //
DROP TRIGGER IF EXISTS LoyaltyPointsAdjustment;
CREATE TRIGGER LoyaltyPointsAdjustment
AFTER UPDATE ON CusOrder
FOR EACH ROW
BEGIN
    -- Working totals for this order/user
    DECLARE v_points           INT DEFAULT 0;  
    DECLARE v_pointsEarned     INT DEFAULT 0;
    DECLARE v_pointsSpent      INT DEFAULT 0;
    DECLARE v_pointsToCredit   INT DEFAULT 0;
    DECLARE v_pointsToDeduct   INT DEFAULT 0;

    -- When an order becomes Delivered, credit points (once, without duplicates)
    IF NEW.orderStatus = 'Delivered' AND (OLD.orderStatus <> 'Delivered' OR OLD.orderStatus IS NULL) THEN
        -- Compute points only if payments qualify (enforced inside calcLoyaltyPoints)
        SET v_points = calcLoyaltyPoints(NEW.orderID);
        IF v_points IS NULL THEN SET v_points = 0; END IF;

        -- Existing history for this order (to avoid over-crediting)
        SELECT COALESCE(SUM(pointsEarned), 0)
          INTO v_pointsEarned
          FROM LoyaltyTransaction
         WHERE userID = NEW.userID AND orderID = NEW.orderID;

        SELECT COALESCE(SUM(pointsSpent), 0)
          INTO v_pointsSpent
          FROM LoyaltyTransaction
         WHERE userID = NEW.userID AND orderID = NEW.orderID;

        -- Net still to credit = target points - already net credited
        SET v_pointsToCredit = v_points - (v_pointsEarned - v_pointsSpent);
        IF v_pointsToCredit < 0 THEN SET v_pointsToCredit = 0; END IF;

        -- Apply missing credit, if any
        IF v_pointsToCredit > 0 THEN
            UPDATE User
               SET loyaltyPoints = loyaltyPoints + v_pointsToCredit
             WHERE userID = NEW.userID;

            INSERT INTO LoyaltyTransaction(userID, orderID, pointsEarned, pointsSpent)
            VALUES (NEW.userID, NEW.orderID, v_pointsToCredit, 0);
        END IF;
    END IF;

    -- When a Delivered order becomes Cancelled/Returned, deduct previously earned points
    IF NEW.orderStatus IN ('Cancelled','Returned') AND OLD.orderStatus = 'Delivered' THEN
        -- Totals so far for this order
        SELECT COALESCE(SUM(pointsEarned), 0)
          INTO v_pointsEarned
          FROM LoyaltyTransaction
         WHERE userID = NEW.userID AND orderID = NEW.orderID;

        SELECT COALESCE(SUM(pointsSpent), 0)
          INTO v_pointsSpent
          FROM LoyaltyTransaction
         WHERE userID = NEW.userID AND orderID = NEW.orderID;

        -- Deduct the net that was earned
        SET v_pointsToDeduct = v_pointsEarned - v_pointsSpent;
        IF v_pointsToDeduct < 0 THEN SET v_pointsToDeduct = 0; END IF;

        -- Apply deduction and log a Spend entry
        IF v_pointsToDeduct > 0 THEN
            UPDATE User
               SET loyaltyPoints = loyaltyPoints - v_pointsToDeduct
             WHERE userID = NEW.userID;

            INSERT INTO LoyaltyTransaction(userID, orderID, pointsEarned, pointsSpent)
            VALUES (NEW.userID, NEW.orderID, 0, v_pointsToDeduct);
        END IF;
    END IF;
END //
DELIMITER ;

-- 4.3: TESTING
-- Trigger 1 Testing 
	-- Case 1: Requested amount > purchased price 
		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:00:00',
			refundAmount = 200.00
		WHERE returnID = 5;

		-- Check 
			SELECT * FROM Refund WHERE returnID = 5;
		-- Outcome: exactly 1 row; refundAmount = 149.00 (capped to priceAtPurchase*quantity for orderItemID=17).
		SELECT orderID, orderStatus FROM CusOrder WHERE orderID = 9;
		-- Outcome: orderStatus = 'Returned'.

	-- Case 2: Re-accept same return (no duplicate refund)
		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:05:00'
		WHERE returnID = 5;
		
        -- Check
			SELECT COUNT(*) AS 'Number of refund' FROM Refund WHERE returnID = 5;
		-- Outcome: Number of refund = 1 (still 1, no duplicate created).
	
    -- Case 3: Updating 'Declined' -> No trigger applied
		UPDATE ReturnedItem
		SET returnStatus = 'Declined',
			decisionDate = '2025-10-17 12:10:00'
		WHERE returnID = 2;

		-- Check
			SELECT * FROM Refund WHERE returnID = 2;
		-- Outcome: 0 rows (no refund).
        
	-- Case 4: Exact refund amount and execute successful 
		INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
		VALUES (1001, 1, 59.90, 'Delivered', '2025-10-17 12:15:00');

		INSERT INTO OrderItem(orderItemID, orderID, productID, quantity, priceAtPurchase)
		VALUES (10001, 1001, 3, 2, 29.95);
		
		INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20001, 10001, 'exact cap 59.90', '2025-10-17 12:16:00', 'Pending', 59.90);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:17:00'
		WHERE returnID = 20001;

		-- Check
			SELECT refundAmount FROM Refund WHERE returnID = 20001;
		-- Outcome: refundAmount = 59.90 (full cap).
			SELECT orderStatus FROM CusOrder WHERE orderID = 1001;
		-- Outcome: 'Returned'.
        
	-- Case 5: Partial refund (less than purchased price)
		INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
		VALUES (1002, 1, 59.90, 'Delivered', '2025-10-17 12:20:00');

		INSERT INTO OrderItem(orderItemID, orderID, productID, quantity, priceAtPurchase)
		VALUES (10002, 1002, 3, 2, 29.95);
        
        INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20002, 10002, 'partial 20', '2025-10-17 12:21:00', 'Pending', 20.00);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:22:00'
		WHERE returnID = 20002;

		-- Check
			SELECT refundAmount FROM Refund WHERE returnID = 20002;
		-- Outcome: refundAmount = 20.00; remaining total amount = 39.90.
        
	-- Case 6: Multi-refund same order item with prior 20 in case 5, not allow exceed purchased price
		INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20003, 10002, 'multi 30', '2025-10-17 12:23:00', 'Pending', 30.00);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:24:00'
		WHERE returnID = 20003;

		INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20004, 10002, 'multi 20 -> cap 9.90', '2025-10-17 12:25:00', 'Pending', 20.00);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:26:00'
		WHERE returnID = 20004;

		-- Check
			SELECT returnID, refundAmount FROM Refund WHERE returnID IN (20002, 20003, 20004);
		-- Outcome: (20002, 20.00), (20003, 30.00), (20004, 9.90); total = 59.90 (cap reached).
	
    -- Case 7: No refund amount left (using the same data testing with case 5 and 6)
		INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20005, 10002, 'no headroom', '2025-10-17 12:27:00', 'Pending', 1.00);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:28:00'
		WHERE returnID = 20005;
		-- Outcome: trigger SIGNAL error: 'no refundable balance remains.'; no new Refund row.

	-- Case 8: NULL refund amount, automatically add to full purchased price 
		INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
		VALUES (1003, 1, 73.50, 'Delivered', '2025-10-17 12:30:00');

		INSERT INTO OrderItem(orderItemID, orderID, productID, quantity, priceAtPurchase)
		VALUES (10003, 1003, 5, 3, 24.50);

        INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20006, 10003, 'NULL req', '2025-10-17 12:31:00', 'Pending', NULL);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:32:00'
		WHERE returnID = 20006;

		-- Check
			SELECT refundAmount FROM Refund WHERE returnID = 20006;
		-- Outcome: refundAmount = 73.50 (took full purchased price because request was NULL).
        
	-- Case 9: refund requested <= 0 
		-- requested = 0
        INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20007, 10003, 'zero req', '2025-10-17 12:33:00', 'Pending', 0.00);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:34:00'
		WHERE returnID = 20007;
		-- Outcome: trigger SIGNAL error; no Refund row created.
		
        -- requested < 0
		INSERT INTO ReturnedItem(returnID, orderItemID, returnReason, requestedAt, returnStatus, refundAmount)
		VALUES (20008, 10003, 'negative req', '2025-10-17 12:35:00', 'Pending', -10.00);

		UPDATE ReturnedItem
		SET returnStatus = 'Accepted',
			decisionDate = '2025-10-17 12:36:00'
		WHERE returnID = 20008;
		-- Outcome: trigger SIGNAL error; no Refund row created.

-- Trigger 2 Testing
	-- Case 1: Order status change from Processing -> Delivered with full eligible payments (Credited successfully)
		INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
		VALUES (1101, 1, 119.80, 'Processing', '2025-10-17 13:00:00');

		INSERT INTO OrderItem(orderItemID, orderID, productID, quantity, priceAtPurchase)
		VALUES (11001, 1101, 3, 4, 29.95);

		INSERT INTO Payment(paymentID, orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
		VALUES (9001, 1101, 1, 119.80, '2025-10-17 13:01:00', 'Completed');

		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 1101;

		-- Check
			SELECT * FROM LoyaltyTransaction WHERE orderID = 1101 ORDER BY transactionDate;
		-- Outcome: one Earn row with pointsEarned = 120, pointsSpent = 0.
			SELECT userID, loyaltyPoints FROM User WHERE userID = 1;
		-- Outcome: user's loyaltyPoints increased by +120 from its previous value.
        
	-- Case 2: Duplicate Update (No extra loyalty point transaction)
		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 1101;

		-- Check
			SELECT count(*) FROM LoyaltyTransaction WHERE orderID = 1101 ORDER BY transactionDate;
		-- Outcome: unchanged (still exactly one Earn row).

	-- Case 3: Delivered order status change from 'Delivered' to 'Returned' (deduct credited points)
		UPDATE CusOrder SET orderStatus = 'Returned' WHERE orderID = 1101;

		-- Check
			SELECT * FROM LoyaltyTransaction WHERE orderID = 1101 ORDER BY transactionDate;
		-- Outcome: a new Spend row with pointsSpent = 120 (deduct exactly what was credited)
			SELECT userID, loyaltyPoints FROM User WHERE userID = 1;
		-- Outcome: user's loyaltyPoints decreased by -120 (net back to pre-L1 level).
        
	-- Case 4: Order status change from 'Returned' to 'Delivered' (Re credit)
		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 1101;

		-- Check
			SELECT * FROM LoyaltyTransaction WHERE orderID = 1101 ORDER BY transactionDate;
		-- Outcome: another Earn row with pointsEarned = 120 (re-credited).
        
	-- Case 5: Delivered order status change from 'Delivered' to 'Cancelled' (deduct credited points)
		UPDATE CusOrder SET orderStatus = 'Cancelled' WHERE orderID = 1101;

		-- Check
			SELECT * FROM LoyaltyTransaction WHERE orderID = 1101 ORDER BY transactionDate;
		-- Outcome: a new Spend row with pointsSpent = 120 (deduct again).

	-- Case 6: Force Delivered when payments NOT eligible (no credit)
		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 2;

		-- Check
			SELECT * FROM LoyaltyTransaction WHERE orderID = 2;
		-- Outcome: 0 rows (no credit because paymentStatus was not Completed/Approved to match total).
        
	-- Case 7: Order status change from 'Processing' -> Cancelled (No credit/ No deduction)
		INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
		VALUES (1102, 1, 50.00, 'Processing', '2025-10-17 13:10:00');

		UPDATE CusOrder SET orderStatus = 'Cancelled' WHERE orderID = 1102;

		-- Check
			SELECT * FROM LoyaltyTransaction WHERE orderID = 1102;
		-- Outcome: 0 rows (no Earn, no Spend).

	-- Case 8: Changing order status of a order multiple time (Verification last amount)
		INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
		VALUES (1103, 1, 199.75, 'Processing', '2025-10-17 13:20:00');

		INSERT INTO OrderItem(orderItemID, orderID, productID, quantity, priceAtPurchase)
		VALUES (11003, 1103, 8, 5, 39.95);

		INSERT INTO Payment(paymentID, orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
		VALUES (9002, 1103, 1, 199.75, '2025-10-17 13:21:00', 'Completed');

		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 1103;   -- Earn 200
		UPDATE CusOrder SET orderStatus = 'Returned'  WHERE orderID = 1103; -- Spend 200
		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 1103;   -- Earn 200
		UPDATE CusOrder SET orderStatus = 'Cancelled' WHERE orderID = 1103;   -- Spend 200
		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 1103;   -- Earn 200 (final state)

		-- Check
			SELECT SUM(pointsEarned) AS pointsEarned, SUM(pointsSpent) AS pointsSpent
			FROM LoyaltyTransaction WHERE orderID = 1103;
		-- Outcome: earned = 600, spent = 400 (User's loyaltyPoints +200, matching final Delivered).
	
			SELECT userID, loyaltyPoints FROM User WHERE userID = 1;
		-- Outcome: user's loyaltyPoints increased by 200.
            
	-- Case 9: Same user, different order (check if user's loyaltyPoints is increase by the total loyalty points from all orders)
		INSERT INTO CusOrder(orderID, userID, totalAmount, orderStatus, createdAt)
		VALUES (1104, 1, 59.90, 'Processing', '2025-10-17 13:30:00');

		INSERT INTO OrderItem(orderItemID, orderID, productID, quantity, priceAtPurchase)
		VALUES (11004, 1104, 3, 2, 29.95);

		INSERT INTO Payment(paymentID, orderID, paymentMethodID, amountPaid, paymentDate, paymentStatus)
		VALUES (9003, 1104, 1, 59.90, '2025-10-17 13:31:00', 'Completed');

		UPDATE CusOrder SET orderStatus = 'Delivered' WHERE orderID = 1104;

		-- Check
			SELECT orderID, pointsEarned, pointsSpent, transactionDate
			FROM LoyaltyTransaction
			WHERE orderID IN (1103, 1104)
			ORDER BY orderID, transactionDate;
		-- Outcome: 1104 shows one Earn row with pointsEarned = 60, results for 1103 unchanged.

			SELECT userID, loyaltyPoints FROM User WHERE userID = 1;
		-- Outcome: user's loyaltyPoints last updated from case 8 increased by +60.

