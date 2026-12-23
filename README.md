# SwiftRoute - Delivery Operations Companion App

A cross-platform Flutter mobile application built as **Project 2** for the **Arrowstack Flutter App Development Internship**.

## 🚀 Features
- **Driver Route Dashboard:** View assigned deliveries with live status counters (Active, Delivered, Issues) and zone filters.
- **Simulated Route Preview:** Interactive route card displaying zone, distance, and estimated time of arrival (ETA).
- **Real-Time Status Tracking:** Step-by-step progress tracker (`Assigned` ➔ `In Transit` ➔ `Delivered`).
- **Proof of Delivery (POD):** Capture receiver name and OTP/delivery remarks upon completion.
- **Exception Reporting:** Log delivery issues (e.g., Customer Not Available, Wrong Address) with driver remarks.
- **Local Persistence:** Uses `shared_preferences` to persist task updates locally.

## 🛠️ Tech Stack
- **Framework:** Flutter & Dart
- **State Management:** StatefulWidget (`setState`)
- **Local Storage:** `shared_preferences`
- **UI:** Material 3 with custom route visualization & responsive mobile frame

## ▶️ How to Run
1. Clone this repository:
   ```bash
   git clone https://github.com
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```
