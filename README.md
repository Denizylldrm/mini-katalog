# Mini Katalog Uygulaması

Flutter ve Dart ile hazırlanmış çevrimdışı bir ürün kataloğu. Ana sayfada 20 ürünün görseli, adı ve fiyatı gösterilir. Arama kutusu ürün adına göre listeyi anında süzer. Bir karta dokunarak ürünün açıklamasını ve teknik özelliklerini açabilir, ürünü sepete ekleyebilirsiniz. Sağ üstteki çanta simgesi sepetteki ürünleri ve adetlerini gösterir. Aynı ürünü yeniden eklemek adedini artırır. Sepet uygulama oturumu boyunca bellekte tutulur.

## Çalıştırma

Geliştirme sürümleri **Flutter 3.50.1** (stable) ve **Dart 3.14.0**. Dart, Flutter SDK ile birlikte gelir. Android geliştirme için Android Studio, Android SDK ve bir Android emülatörü veya USB hata ayıklaması etkin bir cihaz gerekir.

1. Projeyi indirip bu dosyanın bulunduğu klasörde bir terminal açın.
2. Aşağıdaki komutlarla araçları denetleyip bağımlılıkları hazırlayın.
3. Android Studio Device Manager üzerinden sanal cihazı başlatın veya fiziksel cihazınızı bağlayın.
4. Cihaz kimliğini listeden alın ve son komutta kullanın.

```sh
flutter doctor -v
flutter pub get
flutter devices
flutter run -d <cihaz-kimliği>
```

Chrome üzerinde çalıştırmak için `flutter run -d chrome`, Android için hata ayıklama APK’sı üretmek üzere `flutter build apk --debug` kullanın. iOS hedefinin derlenmesi için macOS ve Xcode gerekir.

## Yapı ve veri

| Konum | İçerik |
| --- | --- |
| `lib/main.dart` | Tema ve yerel JSON yükleme |
| `lib/models/product.dart` | Ürün modeli, `fromJson` ve `toJson` dönüşümleri |
| `lib/screens/catalog.dart` | Banner, arama, ürün kartları ve sepet |
| `lib/screens/detail.dart` | Ürün açıklaması, fiyat, özellikler ve sepete ekleme |
| `assets/products.json` | Kaynaktan alınan 20 ürünün JSON kopyası |
| `assets/images/` | Banner ve 20 ürün görseli |
| `test/` | Arama, gezinme ve sepet akışını sınayan widget testi |
| `screenshots/` | Çalışan uygulamadan alınan ekran görüntüleri |

Kartlar `GridView.builder` ile oluşturulur. `Navigator.push` ile açılan `MaterialPageRoute`, ürünü `RouteSettings.arguments` içinde taşır. Detay ekranı seçilen ürünü `Navigator.pop` ile geri gönderir. Katalog ekranı `setState` ile sepeti ve rozeti günceller. Veriyi okumak için Dart’ın yerleşik `dart:convert` kütüphanesi kullanılır. Arayüz yalnızca Flutter SDK içindeki `material.dart` bileşenlerini kullanır. Testler SDK ile gelen `flutter_test` üzerinde çalışır.

Ürün adları, açıklamalar, fiyatlar ve görseller eğitim amaçlı örnek veridir. Orijinal dil, para birimi ve kaynak bilgileri korunmuştur. Uygulama gerçek sipariş oluşturmaz. [Ürün verisi](https://wantapi.com/products.php) · [Banner](https://wantapi.com/assets/banner.png)

## Doğrulama

```sh
flutter analyze --no-fatal-infos
flutter test
flutter build web
```

Flutter 3.50.1 analizörü, yönergenin istediği `material.dart` içe aktarımı için kullanımdan kaldırılma bildirimi verir. Widget testi ürün sayısını, sonuçsuz aramayı, tek ürüne filtrelemeyi, detaydan geri dönmeyi ve aynı ürünü iki kez ekleyince sepette iki adet görünmesini denetler.

## Ekran görüntüleri

Çalışan Flutter web uygulamasından mobil ekran boyutunda alınmıştır.

| Katalog | Ürün detayı | Sepet |
| --- | --- | --- |
| ![Katalog](screenshots/01-katalog.png) | ![Ürün detayı](screenshots/02-urun-detayi.png) | ![Sepet](screenshots/03-sepet.png) |

## Teslim doğrulaması

Android API 36 için debug APK üretildi ve APK Signature Scheme v2 imzası doğrulandı. Web derlemesi ve widget testi başarıyla tamamlandı. Windows üzerinde hazırlanan API 36 sanal cihazı donanım hızlandırmasını kullanamadı ve yazılım modunda ADB çevrimdışı kaldı. Android cihaz üzerinde açılış doğrulaması bekliyor. iOS hedefi kaynak projeye dahildir.

