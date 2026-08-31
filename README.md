# 🛒 Shopease - E-Commerce App (ITI Graduation Project)

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/firebase-%23039BE5.svg?style=for-the-badge&logo=firebase)
![SQLite](https://img.shields.io/badge/sqlite-%2307405E.svg?style=for-the-badge&logo=sqlite&logoColor=white)

## 📌 Project Overview
A full-featured E-Commerce mobile application built from scratch using **Flutter**. This application was developed as the final graduation project for the **Information Technology Institute (ITI)** 1-month Summer Camp. 

The app demonstrates a complete e-commerce flow, focusing on clean architecture, robust state management, and seamless integration between cloud services and local databases.

## ✨ Key Features
* **🔐 Secure Authentication:** User login and registration via Firebase Authentication (Supports both Email/Password and **Google Sign-In**).
* **📦 Dynamic Product Catalog:** Fetches and displays products, categories, and reviews dynamically using **RESTful APIs**.
* **🛒 Cart & 💖 Wishlist Management:** Utilizes **Sqflite** for local storage, ensuring ultra-fast performance. (Engineered with a composite primary key `id + uid` to strictly separate local data between different users on the same device).
* **⚡ Reactive UI:** Entire application state is managed using **Cubit (BLoC Pattern)** for a smooth, lag-free user experience.
* **☁️ Cloud Orders:** User data and order history are securely managed and synced using **Cloud Firestore**.

## 🛠️ Tech Stack & Architecture
* **Framework:** Flutter / Dart
* **State Management:** Cubit (flutter_bloc)
* **Backend & Auth:** Firebase Auth, Google Sign-In, Cloud Firestore
* **Local Storage:** Sqflite (SQLite for Flutter)
* **API Integration:** HTTP / Dio for REST API consumption
* **Architecture:** Feature-based Clean Architecture (Separation of UI, Cubit, Repo, and Models).

## 📸 Screenshots
*(Hint: Replace these placeholder links with actual screenshots of your app)*

| Login Screen | Home Screen | Product Details | Cart Screen |
| :---: | :---: | :---: | :---: |
| <img src="https://via.placeholder.com/200x400.png?text=Login+Screen" width="200"> | <img src="https://via.placeholder.com/200x400.png?text=Home+Screen" width="200"> | <img src="https://via.placeholder.com/200x400.png?text=Details+Screen" width="200"> | <img src="https://via.placeholder.com/200x400.png?text=Cart+Screen" width="200"> |

## 🚀 How to Run the Project
If you want to run this project locally, follow these steps:

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/2omarshawky2/Graduation_Project_ITI.git](https://github.com/2omarshawky2/Graduation_Project_ITI.git)
