# 📱 Flutter MessageBird – Yes / No Chat

A simple chat-style application developed in **Flutter** that consumes the **Yes/No API** to respond in real time with **Sí / No** answers accompanied by animated **GIFs**.

This project is ideal as a starter application for learning and practicing core **Flutter concepts**, including state management, asynchronous calls, API consumption, providers, clean architecture, and dynamic UI rendering.

---

## ✨ Features

✔️ Real-time chat interface  
✔️ User message input  
✔️ Automatic responses using the **Yes/No API**  
✔️ Bot replies with **Sí / No**  
✔️ Animated **GIFs** rendered below each response  
✔️ Messages aligned by sender (user / bot)  
✔️ Smooth auto-scroll to the latest message  
✔️ Clean and simple UI  

---

## 🧠 Application Logic

- The user sends a message through the input field
- If the message ends with a question mark (`?`), the app:
  - Calls the **https://yesno.wtf/api**
  - Receives a response with:
    - `answer` → yes / no
    - `image` → GIF URL
- The app:
  - Translates the response to **Sí / No**
  - Renders the text message
  - Displays the corresponding **GIF**
- Messages are updated instantly using **Provider**

---

## 🛠️ Technologies Used

- 💙 **Flutter**
- 🎯 **Dart**
- 🌐 **Dio** (HTTP client)
- 🧠 **Provider** (state management)
- 🧩 Widgets such as:
  - `Scaffold`
  - `AppBar`
  - `ListView.builder`
  - `TextField`
  - `Column`
  - `StatelessWidget`
  - `ChangeNotifier`
  - `Image.network`

---

## ▶️ How to Run the Project

1. Clone this repository:
```bash
git clone https://github.com/mauripucheta1/Mobile-App-Bird.git
```

2. Enter the project directory:
```bash
   cd Counter-Application-Flutter
```

3. Install dependencies:
```bash
   flutter pub get
```

4. Run the application:
 ```bash
   flutter run
 ```

## 🎯 Project Objective

This project was created for educational purposes to help understand:
* State management with Provider
* Async API calls using Dio
* Clean separation between:
* Infrastructure
* Domain
* Presentation
* Conditional UI rendering
* Handling real-time UI updates
* Best practices in Flutter architecture

## 👨‍💻 Author

Developed by Mauricio Pucheta
Made with ❤️ and Flutter
