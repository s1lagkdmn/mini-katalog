# Mini Katalog Uygulaması (NovaStore)

Flutter ile geliştirilmiş basit bir ürün katalog uygulaması. Ürünler listelenir, arama ve kategori filtresi yapılabilir, ürün detayı görüntülenebilir ve ürünler sepete eklenebilir. Sepet ve sipariş kısmı demo amaçlıdır, gerçek ödeme yapılmaz.

## Özellikler

- Ana sayfada GridView ile ürün kartları
- Türkçe karakter uyumlu arama ve kategoriye göre filtreleme
- Ürün detay sayfası (Route Arguments ile veri taşıma)
- Sepete ekleme ve sepetten çıkarma (basit state yönetimi)
- Ürün verisi JSON dosyasından okunur (assets/data/products.json)
- Ürün görselleri DummyJSON test servisinden yüklenir
- Ekstra paket kullanılmadı, sadece Flutter'ın kendi kütüphaneleri

## Kullanılan Flutter Sürümü

Flutter 3.50.2 (Dart 3.14.2)

<!-- `flutter --version` komutunun çıktısını buraya yazın -->

## Proje Yapısı

```
lib/
├── main.dart                     # Uygulama girişi, tema ve route tanımları
├── models/
│   └── product.dart              # Ürün model sınıfı (fromJson / toJson)
├── data/
│   └── product_repository.dart   # JSON dosyasından veri okuma
├── state/
│   └── cart.dart                 # Sepet simülasyonu
├── utils/
│   └── text_utils.dart           # Türkçe karakter uyumlu arama
├── screens/
│   ├── home_screen.dart          # Ana sayfa ve ürün listesi
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
└── widgets/
    ├── product_card.dart
    ├── product_image.dart
    └── promo_banner.dart         # İndirim banner'ı
assets/
├── data/products.json
└── images/
```

## Çalıştırma Adımları

1. Flutter SDK kurulu olmalıdır. Kontrol için:
   ```bash
   flutter doctor
   ```
2. Projeyi klonlayın:
   ```bash
   git clone https://github.com/s1lagkdmn/mini-katalog.git
   cd mini-katalog
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Android emülatörünü açın ya da telefonu bağlayın, sonra çalıştırın:
   ```bash
   flutter run
   ```

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet |
|---|---|---|
| <img src="screenshots/home.png" width="250"> | <img src="screenshots/detail.png" width="250"> | <img src="screenshots/cart.png" width="250"> |

| Sipariş Onayı | Boş Sepet |
|---|---|
| <img src="screenshots/order.png" width="250"> | <img src="screenshots/cart_empty.png" width="250"> |

## Not

Bu proje Flutter eğitimi kapsamında eğitim ve demo amaçlı hazırlanmıştır.
