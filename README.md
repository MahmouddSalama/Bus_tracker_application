# 🚌 Bus Tracker App

A comprehensive Flutter-based school bus tracking and booking system designed to provide real-time updates and secure management for administrators, drivers, and parents.

---

## 🌟 Key Features

The application is tailored for three primary user roles:

### 👨‍💼 Administrator
- **Dashboard Management**: Oversee the entire ecosystem from a central hub.
- **User & Driver Oversight**: View and manage all registered users and drivers.
- **Fleet Management**: Monitor bus status and license information.

### 🚛 Driver
- **Bus Registration**: Easily add new buses with details like model, year, and license number.
- **Order Management**: View booking requests and track order details.
- **Real-time Communication**: Integrated chat system to stay in touch with parents.

### 👪 User (Parent)
- **Child Management**: Register and track multiple children within the app.
- **Smart Booking**: Select vehicles and book trips with integrated location services.
- **Live Location Tracking**: View the real-time location of the bus on Google Maps.
- **Flexible Payments**: Support for multiple payment methods and discount codes.

---

## 🚀 Tech Stack

- **Framework**: [Flutter](https://flutter.dev/) (v3.5.3+)
- **Maps & Location**: 
  - `google_maps_flutter`: High-performance map integration.
  - `geolocator`: Precise real-time GPS tracking.
- **State Management**: `provider` for robust data flow.
- **UI/UX Components**:
  - `animated_text_kit`: Smooth, modern text animations.
  - `modal_progress_hud_nsn`: Professional loading indicators.
  - `qr_flutter`: QR code generation for secure identification.
- **Utilities**:
  - `image_picker`: Easy image uploads for profiles and vehicles.
  - `uuid`: Secure unique identifiers for users and bookings.

---

## 🛠️ Installation & Setup

### Prerequisites
- Flutter SDK installed on your machine.
- A Google Maps API Key.
- Android Studio / VS Code with Flutter extensions.

### Steps
1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   ```
2. **Install dependencies**:
   ```bash
   flutter pub get
   ```
3. **Setup Maps**:
   - Add your [Google Maps API Key](https://developers.google.com/maps/documentation/android-sdk/get-api-key) to the respective `AndroidManifest.xml` and `AppDelegate.swift` files.
4. **Run the app**:
   ```bash
   flutter run
   ```

---

## 📁 Project Structure

```text
lib/
├── functions/    # Helper functions (Image picking, UI scaling)
├── models/       # Data models (User, Bus, Book, Message)
├── providers/    # State management logic
├── screens/      # UI Screens (Categorized by role: admin, driver, users)
├── widgets/      # Reusable UI components
└── statics/      # Static colors and styles
```

---

## 🎨 Design Aesthetics

- **Primary Colors**: Deep Navy and vibrant accents for high contrast.
- **Typography**: Uses the `Pacifico` font for a friendly, modern feel.
- **User Experience**: Focused on ease of use with clean layouts and intuitive navigation.

---

## 🔮 Future Roadmaps
- [ ] Push Notifications for bus arrival and departure.
- [ ] Integrated Route Optimization for drivers.
- [ ] Multi-language support.
- [ ] In-app wallet and transaction history.

---

Developed with ❤️ for safer and smarter school commutes.
