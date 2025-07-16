# README
## Online Book Shopping System
## Team Members:
  1. Eric Jun - esjun@ncsu.edu
  2. Kruthi Rajeshwar - krajesh@ncsu.edu
  3. Manan Manojkumar Tiwari - mtiwari3@ncsu.edu
     
# Hosted Site: Online Book Shopping System - http://152.7.176.65:8080/

# Introduction
Welcome to the Online Book Shopping System documentation! This document provides an overview of our web-based book shopping system built on Ruby on Rails.

# System Overview
The Book Shopping System is a web based application that simplifies the process of buying books online. Here are the key features and functionalities of the system:

# User Roles:
1. Admin: There is only one administrator who has exclusive access to perform CRUD (Create, Read, Update, Delete) operations on various aspects of the system, including book data, user profiles, transactions, and reviews.

  username: admin
  
  password: adminpassword

2. User: Multiple users can sign up and log in to the system. Users can view available books, buy books, provide reviews for the books they bought, edit their profiles.

# Core Features:
# 1. Book Browsing & Shopping
  a. View Books: Users can browse and view a list of all available books, with options to filter by genre, author, rating, or price.

  b. Purchase Books: Users can purchase books by adding them to their shopping cart. The total price is dynamically updated as they add items and adjust quantities.

# 2. Order Management
  a. My Orders: Users can view all the books they've purchased.

  b. Review Orders: After receiving a book, users can leave a review of their purchase. This feature is activated only after buying the book.

# 3. User Management
  a. User Registration and Login: Users can sign up for an account and securely log in. Session management ensures that login credentials are remembered while the session is active.

  b. Edit Profile: Users can update their profile information, including addresses and payment methods, at any time.

# 4. Feedback and Reviews
  a. Provide Feedback and Ratings: After buying a book, users can give reviews for the book. This helps improve the quality of the service and provides insights for other buyers.

  b. View Reviews: Users can view reviews left by other customers, helping them make informed decisions when selecting books. Reviews can be filtered by username and book name.

  c. Edit Reviews: Users can edit their own reviews if they want to update their feedback.

# 5. Admin Privileges
  a. Admin Dashboard: The admin has access to a dashboard where they can manage all aspects of the system, including users, books, transactions, and reviews.

  b. CRUD Operations: The admin can perform Create, Read, Update, and Delete operations on records related to books, user profiles, transactions, and reviews. This ensures the system remains updated and accurate at all times.

# Getting Started
To get started with the Online Book shopping system, follow these steps:

1. User Registration: If you are a new user, sign up for an account to access the bookstore.

2. User Login: Log in to your account using your credentials. The system will remember your login session for future use.

3. Explore Books: Browse the collection of available books, filter by author or reviews, and select the books you'd like to buy.

4. Purchase Books: Select the desired books and make the transaction. 

5. Provide Feedback: After buying your books, share your reviews on the books to help other users.

6. Profile Management: Edit your profile information, including your address and payment methods, whenever necessary to keep it up to date.

7. Admin Access: If you are an admin, access the admin dashboard to manage books, orders, users, and reviews.

# Screenshots:

![](HomePage.png)

![](Users.png)

![](UserHomePage.png)

![](EditUser.png)

![](Books.png)

![](Admin.png)

![](Transactions.png)

# Notes

Ruby version: 3.2.0
Rails Version: 7.2.1

Deployed on NCSU VCL

To seed database with this data, perform 
rails db:seed

Make sure to have .tool-versions inside of the directory on the bottom level! I generated mine using asdf.


Note to the reviewers that I changed the login session functionality from Amazezone to be more secure, by relying on a sessionId field and not just passing in the user id to the session cookie. 

