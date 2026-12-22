<div align="center">

# 🍔 Food Delivery Made by Nafi

### A Bengali food delivery Android app with online sync, an admin panel and a Bengali AI voice assistant

**Order food • Track orders • Admin control • Everything synced online**

[![Download App](https://img.shields.io/badge/DOWNLOAD_APP-Download_APK-2EA44F?style=for-the-badge&logo=android&logoColor=white)](https://drive.google.com/file/d/1GCtLCQ69nD6posN0okncUb_Fvhv3KM5d/view?usp=drivesdk)
[![Source Code](https://img.shields.io/badge/SOURCE_CODE-View_Repository-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rafiulqadornafi/food-delivery-made-by-nafi)

</div>

---

## 📥 Download the App

Download the ready-to-install Android APK from Google Drive:

**👉 [Download Food Delivery Made by Nafi (APK)](https://drive.google.com/file/d/1GCtLCQ69nD6posN0okncUb_Fvhv3KM5d/view?usp=drivesdk)**

After downloading, open the file and allow "Install unknown apps" once if your phone asks. Then install and open the app.

---

## ✨ Features

- 🏠 **Beautiful splash screen** with the app logo and a real-food background
- 🍛 **12 Bangladeshi foods** with real food photos and ৳ prices — kacchi, biryani, tehari, burger, pizza, fuchka, chowmein, kebab, faluda, mishti doi and more
- 🔍 **Search, categories and favourites**
- 👁️ **View Details** for every product — big image, description, rating, quantity selector and live total
- 🛒 **Cart and checkout** with Cash on Delivery and bKash payment options
- 📦 **Order tracking** with live status, cancel and reorder
- 🤖 **Bengali AI voice assistant** that greets you in Bengali and speaks the menu, cart, order status and today's offer
- 🌙 **Dark mode** and **Bangla / English** language switch
- ⚙️ **Working settings** — profile, theme, language and notifications, saved on the phone

### 🔐 Admin Panel (password protected)

Only the admin can enter Admin Settings to:

- 💰 Update every item's **price, rating and discount percentage** — discounted prices show with a badge and a struck-through old price
- 🎁 Set a **today's offer announcement** — it appears as a Home banner and the AI voice speaks it out loud
- ➕ **Add new foods** with a photo from the gallery, and delete added foods
- 🧾 See **All Orders** — who ordered what, with name, phone, address, items, total and payment method
- 🔊 Turn the **AI voice assistant on or off** for everyone

### ☁️ Online Sync

Admin changes and customer orders sync online through **Firebase Realtime Database**, so every phone with the app sees the latest prices, foods and offers, and placed orders reach the admin's All Orders view.

---

## 🛠️ Tech Stack

| Part | Technology |
| --- | --- |
| Android app | Java (native WebView shell + native Bengali text-to-speech bridge) |
| App interface | HTML, CSS, JavaScript |
| Online database | Firebase Realtime Database (REST sync) |
| Voice | Embedded Bengali voice recordings + Android TextToSpeech |
| Storage | localStorage for cart, orders, favourites and settings |

**Package:** `com.nafi.fooddelivery` · **Version:** 5.0 · **Min Android:** 7.0 (API 24) · **Target:** API 34

---

## 📂 Project Structure

```text
food-delivery-made-by-nafi/
├── app/
│   ├── AndroidManifest.xml
│   ├── assets/
│   │   └── index.html        Full app interface, logic and voice clips
│   ├── res/                  Launcher icon resources
│   └── src/com/nafi/fooddelivery/
│       └── MainActivity.java Android shell, file picker and voice bridge
└── build.sh                  Command-line APK build script
```

---

## 🔧 Build From Source

You need JDK 17 and the Android SDK (platform 34 + build-tools 34.0.0).

1. Set your own values in `app/assets/index.html`:
   - `ADMIN_USER` and `ADMIN_PASS` — your own admin username and password
   - `FIREBASE_URL` — your own Firebase Realtime Database URL
2. Add your launcher icon PNGs under `app/res/mipmap-*/` (`ic_launcher.png`, `ic_launcher_round.png`, `ic_launcher_foreground.png`).
3. Build the APK:

```bash
export ANDROID_SDK=/path/to/android-sdk
bash build.sh
```

The signed APK is created at `FoodDeliveryMadeByNafi.apk` in the project root. The build script creates a local debug keystore automatically if one does not exist.

### Firebase setup

Create a Firebase project, enable **Realtime Database**, and allow read/write on the `menu` and `orders` nodes so admin updates sync to everyone and orders reach the admin:

```json
{
  "rules": {
    "menu": { ".read": true, ".write": true },
    "orders": { ".read": true, ".write": true }
  }
}
```

---

## 👨‍💻 Developer

**Rafiul Qador Nafi** — CSE student at AIUB, Dhaka, Bangladesh

[![GitHub](https://img.shields.io/badge/GitHub-rafiulqadornafi-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rafiulqadornafi)

⭐ If you like this project, give it a star!
