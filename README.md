# MovieZone

- App: Flutter / Dart
- Backend: Node.js Vercel Functions
- Developer: CihuyOnly
- Developer channel: https://t.me/aboutmecihuy
- Original scraper creator: IzzXd
- Original source channel: https://whatsapp.com/channel/0029VbDyL6d9RZAh3JjEM325

## 1. Deploy backend
1. Upload folder ini ke repository GitHub.
2. Import repository ke Vercel.
3. Deploy. Vercel akan memberikan URL, misalnya `https://moviezone-api.vercel.app`.
4. Cek `https://DOMAIN-VERCEL/api/trending`.

Backend hanya meneruskan permintaan API yang dapat diakses secara normal. Backend tidak mengakali challenge, login, CAPTCHA, atau proteksi sumber.

## 2. Jalankan Flutter
Masuk ke folder `app_flutter`, lalu jalankan:
```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=https://DOMAIN-VERCEL
```

Ganti URL dengan domain Vercel milikmu.

## 3. Build APK
```bash
flutter build apk --release --dart-define=API_BASE_URL=https://DOMAIN-VERCEL
```
APK ada di `build/app/outputs/flutter-apk/app-release.apk`.

## Catatan
Jika sumber MovieZone mengembalikan 403/401 atau membutuhkan mekanisme verifikasi, aplikasi akan menampilkan pesan error. Gunakan API resmi/akses yang diberikan pemilik sumber; jangan menambahkan bypass proteksi.
