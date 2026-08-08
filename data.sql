INSERT INTO person_info 
(person_id, firstname, lastname, city, area, state, birthdate, spend_amount)
VALUES
(1, 'Anish', 'Patil', 'Pune', 'Haveli', 'Maharashtra', '1995-06-17', 1500.75),
(2, 'Rohit', 'Sharma', 'Mumbai', 'Andheri', 'Maharashtra', '1987-04-30', 2500.00),
(3, 'Priya', 'Iyer', 'Chennai', 'T Nagar', 'Tamil Nadu', '1992-09-12', 1800.50),
(4, 'Kiran', 'Reddy', 'Hyderabad', 'Banjara Hills', 'Telangana', '1985-11-05', 3200.00),
(5, 'Sneha', 'Nair', 'Kochi', 'Fort Kochi', 'Kerala', '1990-02-20', 2100.25),
(6, 'Vikas', 'Gupta', 'Delhi', 'Karol Bagh', 'Delhi', '1988-07-14', 2750.00),
(7, 'Meera', 'Kapoor', 'Jaipur', 'Malviya Nagar', 'Rajasthan', '1993-03-08', 1950.75),
(8, 'Arjun', 'Singh', 'Lucknow', 'Hazratganj', 'Uttar Pradesh', '1989-12-01', 2300.00),
(9, 'Neha', 'Joshi', 'Nagpur', 'Sitabuldi', 'Maharashtra', '1991-05-22', 1450.00),
(10, 'Suresh', 'Menon', 'Thiruvananthapuram', 'Kazhakoottam', 'Kerala', '1984-08-10', 3100.00),
(11, 'Ritu', 'Chopra', 'Amritsar', 'Ranjit Avenue', 'Punjab', '1996-01-15', 1650.50),
(12, 'Amit', 'Verma', 'Kanpur', 'Swaroop Nagar', 'Uttar Pradesh', '1987-06-25', 2800.00),
(13, 'Pooja', 'Deshmukh', 'Aurangabad', 'CIDCO', 'Maharashtra', '1994-10-09', 1750.00),
(14, 'Rajesh', 'Kumar', 'Patna', 'Kankarbagh', 'Bihar', '1986-02-18', 2600.00),
(15, 'Shalini', 'Mishra', 'Varanasi', 'Assi Ghat', 'Uttar Pradesh', '1992-07-07', 1900.00),
(16, 'Deepak', 'Yadav', 'Indore', 'Vijay Nagar', 'Madhya Pradesh', '1989-09-19', 2250.00),
(17, 'Anita', 'Das', 'Kolkata', 'Salt Lake', 'West Bengal', '1991-12-11', 2400.00),
(18, 'Manoj', 'Bhatia', 'Surat', 'Adajan', 'Gujarat', '1985-05-05', 3000.00),
(19, 'Rakesh', 'Jain', 'Bhopal', 'Arera Colony', 'Madhya Pradesh', '1988-03-03', 2100.00),
(20, 'Sunita', 'Rao', 'Visakhapatnam', 'MVP Colony', 'Andhra Pradesh', '1990-11-21', 1850.00),
(21, 'Ajay', 'Thakur', 'Shimla', 'Mall Road', 'Himachal Pradesh', '1987-01-01', 2700.00),
(22, 'Geeta', 'Pandey', 'Dehradun', 'Rajpur Road', 'Uttarakhand', '1993-04-04', 1600.00),
(23, 'Nikhil', 'Mehta', 'Chandigarh', 'Sector 17', 'Chandigarh', '1989-08-08', 2500.00),
(24, 'Kavita', 'Shah', 'Ahmedabad', 'Navrangpura', 'Gujarat', '1992-02-02', 2000.00),
(25, 'Santosh', 'Kulkarni', 'Solapur', 'Sadar Bazaar', 'Maharashtra', '1986-06-06', 1550.00),
(26, 'Bhavna', 'Tripathi', 'Gorakhpur', 'Golghar', 'Uttar Pradesh', '1994-09-09', 1750.00),
(27, 'Harish', 'Chandra', 'Ranchi', 'Kanke Road', 'Jharkhand', '1985-12-12', 2200.00),
(28, 'Alok', 'Sinha', 'Jamshedpur', 'Bistupur', 'Jharkhand', '1988-10-10', 2450.00),
(29, 'Swati', 'Kulshreshtha', 'Agra', 'Sadar Bazaar', 'Uttar Pradesh', '1991-11-11', 1900.00),
(30, 'Vivek', 'Bhargava', 'Udaipur', 'Hiran Magri', 'Rajasthan', '1987-07-07', 2800.00);  


INSERT INTO Orders 
(order_id, person_id, category, product_name, amount, status, order_amount, 
 wallet_amount_remaining, type_of_payment, description, order_date, delivery_date, city, state)
VALUES
(201, 1, 'Electronics', 'Smartphone', 15000.00, 'orderplaced', 15000.00, 5000.00, 'gpay', 'Latest 5G model', '2026-06-01', '2026-06-05', 'Pune', 'Maharashtra'),
(202, 2, 'Fashion', 'Kurta', 1200.00, 'delivered', 1200.00, 800.00, 'creditcard', 'Cotton kurta for men', '2026-06-02', '2026-06-06', 'Mumbai', 'Maharashtra'),
(203, 3, 'Groceries', 'Rice 10kg', 650.00, 'instock', 650.00, 1200.00, 'debitcard', 'Premium basmati rice', '2026-06-03', NULL, 'Chennai', 'Tamil Nadu'),
(204, 4, 'Electronics', 'Laptop', 55000.00, 'orderplaced', 55000.00, 2000.00, 'amazonbalance', 'Gaming laptop', '2026-06-04', '2026-06-10', 'Hyderabad', 'Telangana'),
(205, 5, 'Books', 'Novel', 450.00, 'delivered', 450.00, 300.00, 'gpay', 'Bestseller fiction', '2026-06-05', '2026-06-08', 'Kochi', 'Kerala'),
(206, 6, 'Electronics', 'Headphones', 2500.00, 'instock', 2500.00, 1000.00, 'creditcard', 'Noise cancelling', '2026-06-06', NULL, 'Delhi', 'Delhi'),
(207, 7, 'Fashion', 'Saree', 3200.00, 'delivered', 3200.00, 500.00, 'debitcard', 'Silk saree', '2026-06-07', '2026-06-11', 'Jaipur', 'Rajasthan'),
(208, 8, 'Groceries', 'Wheat Flour 5kg', 300.00, 'orderplaced', 300.00, 700.00, 'gpay', 'Organic wheat flour', '2026-06-08', '2026-06-12', 'Lucknow', 'Uttar Pradesh'),
(209, 9, 'Electronics', 'Smartwatch', 7000.00, 'delivered', 7000.00, 2000.00, 'amazonbalance', 'Fitness tracker', '2026-06-09', '2026-06-13', 'Nagpur', 'Maharashtra'),
(210, 10, 'Groceries', 'Spices Pack', 950.00, 'instock', 950.00, 400.00, 'creditcard', 'Mixed spices', '2026-06-10', NULL, 'Thiruvananthapuram', 'Kerala'),
(211, 11, 'Fashion', 'Shoes', 2200.00, 'orderplaced', 2200.00, 600.00, 'debitcard', 'Running shoes', '2026-06-11', '2026-06-15', 'Amritsar', 'Punjab'),
(212, 12, 'Electronics', 'Tablet', 18000.00, 'delivered', 18000.00, 3000.00, 'gpay', '10-inch tablet', '2026-06-12', '2026-06-16', 'Kanpur', 'Uttar Pradesh'),
(213, 13, 'Books', 'Textbook', 1200.00, 'instock', 1200.00, 500.00, 'creditcard', 'Engineering subject', '2026-06-13', NULL, 'Aurangabad', 'Maharashtra'),
(214, 14, 'Groceries', 'Milk 2L', 100.00, 'delivered', 100.00, 50.00, 'debitcard', 'Organic milk', '2026-06-14', '2026-06-14', 'Patna', 'Bihar'),
(215, 15, 'Fashion', 'Jeans', 1800.00, 'orderplaced', 1800.00, 400.00, 'amazonbalance', 'Denim jeans', '2026-06-15', '2026-06-19', 'Varanasi', 'Uttar Pradesh'),
(216, 16, 'Electronics', 'Camera', 35000.00, 'delivered', 35000.00, 5000.00, 'gpay', 'DSLR camera', '2026-06-16', '2026-06-20', 'Indore', 'Madhya Pradesh'),
(217, 17, 'Books', 'Poetry Collection', 600.00, 'instock', 600.00, 200.00, 'creditcard', 'Modern poetry', '2026-06-17', NULL, 'Kolkata', 'West Bengal'),
(218, 18, 'Groceries', 'Vegetables Pack', 450.00, 'delivered', 450.00, 150.00, 'debitcard', 'Fresh vegetables', '2026-06-18', '2026-06-18', 'Surat', 'Gujarat'),
(219, 19, 'Fashion', 'T-shirt', 750.00, 'orderplaced', 750.00, 250.00, 'gpay', 'Cotton t-shirt', '2026-06-19', '2026-06-23', 'Bhopal', 'Madhya Pradesh'),
(220, 20, 'Electronics', 'Bluetooth Speaker', 3200.00, 'delivered', 3200.00, 800.00, 'amazonbalance', 'Portable speaker', '2026-06-20', '2026-06-24', 'Visakhapatnam', 'Andhra Pradesh'),
(221, 21, 'Groceries', 'Tea Pack', 550.00, 'instock', 550.00, 300.00, 'creditcard', 'Assam tea', '2026-06-21', NULL, 'Shimla', 'Himachal Pradesh'),
(222, 22, 'Fashion', 'Jacket', 2500.00, 'delivered', 2500.00, 700.00, 'debitcard', 'Winter jacket', '2026-06-22', '2026-06-26', 'Dehradun', 'Uttarakhand'),
(223, 23, 'Electronics', 'Monitor', 12000.00, 'orderplaced', 12000.00, 2000.00, 'gpay', 'LED monitor', '2026-06-23', '2026-06-27', 'Chandigarh', 'Chandigarh'),
(224, 24, 'Books', 'Cookbook', 800.00, 'delivered', 800.00, 300.00, 'amazonbalance', 'Indian recipes', '2026-06-24', '2026-06-28', 'Ahmedabad', 'Gujarat'),
(225, 25, 'Groceries', 'Sugar 5kg', 400.00, 'instock', 400.00, 200.00, 'creditcard', 'Refined sugar', '2026-06-25', NULL, 'Solapur', 'Maharashtra'),
(226, 26, 'Fashion', 'Salwar Suit', 2200.00, 'delivered', 2200.00, 600.00, 'debitcard', 'Cotton salwar suit', '2026-06-26', '2026-06-30', 'Gorakhpur', 'Uttar Pradesh'),
(227, 27, 'Electronics', 'Printer', 8500.00, 'orderplaced', 8500.00, 1500.00, 'gpay', 'Inkjet printer', '2026-06-27', '2026-07-01', 'Ranchi', 'Jharkhand'),
(228, 28, 'Books', 'History Book', 950.00, 'delivered', 950.00, 400.00, 'amazonbalance', 'Indian history', '2026-06-28', '2026-07-02', 'Jamshedpur', 'Jharkhand')













