# 🦠 Covid-19 Tracker App

A Flutter mobile app that shows real-time COVID-19 stats for every country worldwide.

---

## 📱 Screenshots

<div align="center">
  <table>
    <tr>
      <td align="center"><b>Splash</b></td>
      <td align="center"><b>Dashboard</b></td>
      <td align="center"><b>Country List</b></td>
      <td align="center"><b>Search</b></td>
      <td align="center"><b>Country Detail</b></td>
    </tr>
    <tr>
      <td><img src="https://github.com/user-attachments/assets/efbe9c3e-2f84-4176-baaa-b464b1f63924" width="160"/></td>
      <td><img src="https://github.com/user-attachments/assets/17a25f47-a3d1-4612-9deb-521fb1bcc6a3" width="160"/></td>
      <td><img src="https://github.com/user-attachments/assets/65857f1a-6797-46af-a609-7f9e0525e819" width="160"/></td>
      <td><img src="https://github.com/user-attachments/assets/43c6a0c2-a63f-4644-921f-3b5876a0ca83" width="160"/></td>
      <td><img src="https://github.com/user-attachments/assets/e219cc50-1bc3-4519-a50d-524852554b91" width="160"/></td>
    </tr>
  </table>
</div>

---

## ✨ Features

- Global stats: total cases, deaths, recovered, active, critical
- Donut chart for visual breakdown
- Country-wise stats with flag
- Search any country by name
- Shimmer loading placeholders while data fetches
- Clean dark UI

---

## 🛠️ Built With

- **Flutter** — UI framework
- **Dart** — programming language
- **REST API** — live COVID-19 data

---

## 📦 Packages Used

| Package | Purpose |
|--------|---------|
| `http` | API requests |
| `animated_text_kit` | Animated text on splash |
| `pie_chart` | Donut chart on dashboard |
| `flutter_spinkit` | Loading spinners |
| `shimmer` | Skeleton loading effect |
| `cupertino_icons` | iOS-style icons |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK installed
- Android Studio or VS Code

### Run Locally

```bash
git clone https://github.com/Wajid-Ali-130/Flutter-Covid-19-Tracker-App.git
cd Flutter-Covid-19-Tracker-App
flutter pub get
flutter run
```

---

## 📡 API

Data is fetched from the [disease.sh](https://disease.sh) open disease data API.

- Global: `https://disease.sh/v3/covid-19/all`
- Countries: `https://disease.sh/v3/covid-19/countries`

---

## 👨‍💻 Author

**Wajid Ali**  
Flutter Developer | Software Engineering Student  
[GitHub](https://github.com/Wajid-Ali-130)
