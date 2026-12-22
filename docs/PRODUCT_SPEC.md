# PLAN.md — Ezan Vakti Uygulaması (Ürün Sınırları + Kurallar)

**IMPORTANT: All code, file names, variable names, class names, and function names MUST be in English. Only user-facing text and documentation can be in Turkish.**

## 1) Amaç

Türkiye için (başlangıçta) Awqat Salah API üzerinden Diyanet verisini alıp, telefonda lokal saklayan ve bu vakitlere göre bildirim gönderebilen bir mobil uygulama (Android + iOS). İleride yeni ülke/kaynak eklenebilecek şekilde genişlemeye açık olmalı.

## 2) Kapsam sınırları (Net çizgiler)

### 2.1 Dahil (MVP)
- Türkiye lokasyonları için vakitleri çekme (Awqat Salah API - Diyanet verisi).
- Vakitleri cihazda lokal saklama, offline gösterme.
- Kullanıcının lokasyon seçebilmesi (en az il/ilçe seviyesinde).
- Bildirim ayarları:
  - “Vaktinde bildir”
  - “X dakika önce bildir” (X kullanıcı seçer; ör. 5/10/15/30/60)
  - Vakit bazında aç/kapat (imsak/öğle/ikindi/akşam/yatsı vb.)
- İzin yönetimi (bildirim izni başta olmak üzere).
- Hata durumları ve fallback’ler (internet yok, API hata, izin yok).

### 2.2 Hariç (MVP’de yok)
- Sunucu, kullanıcı hesabı, senkronizasyon.
- Online DB, remote config, backend işleri.
- Sosyal özellikler.
- Ezan sesi/streaming gibi medya özellikleri (isteğe bağlı sonra).
- Widget (opsiyonel: MVP sonrası).

## 3) Çekirdek iş kuralları

### 3.1 Vakit Kaynağı
- Varsayılan kaynak: Awqat Salah API üzerinden Diyanet verisi (Türkiye).
- Mimari olarak “kaynak sağlayıcı” konsepti olmalı:
  - Kaynak değiştirmek (gelecekte) mümkün olmalı.
  - Kaynağa özgü parse/format değişiklikleri uygulamanın geri kalanını kırmamalı.

### 3.2 Lokasyon
- Kullanıcı en az bir lokasyon seçer:
  - MVP: tek aktif lokasyon yeterli.
  - Favori lokasyonlar: liste + ekleme + düzenleme uygulandı.
- **Güncel durum (2026-09-17):** Konum bir **Diyanet ilçesi**dir. Seçim, sunucudaki il/ilçe aramasıyla (kutu boşken büyük iller listelenir) veya GPS ile yapılır; GPS'te cihaz koordinatı sunucuda en yakın ilçeye çözülür ve kullanıcı onaylar. Gömülü il/ilçe listesi yoktur; şimdilik yalnız Türkiye (dışı "desteklenmiyor"). Yeni konum **eklemek** internet gerektirir; seçili konum ve önbellek offline çalışmaya devam eder.
- Konum başına hesap parametresi yoktur (Diyanet tablosu veridir); kullanıcı yalnız vakit başına ± dakika düzeltmesi yapabilir (genel ayar, okurken uygulanır). Düzenleme ekranı özel ad ve ilçe değiştirmeyi sunar.
- Lokasyon değişince:
  - Gösterilen vakitler değişir
  - Bildirimler yeniden planlanır (eski lokasyonun bildirimleri iptal edilir)
  - Konumun ilçesi değişirse o konumun vakit önbelleği temizlenip yeniden çekilir; aynı ilçe içinde koordinat değişimi (GPS) önbelleği etkilemez

### 3.3 Offline davranış
- Uygulama internet yokken:
  - En son kaydedilmiş vakitleri (SQLite cache) göstermeli
  - “Son güncelleme zamanı” ve “veri güncellenemedi” gibi net bilgi vermeli
- Cache stratejisi (SQLite):
  - En az “bugün + ileri günler” (ör. 30 gün) tutulması hedeflenir
  - Çok eski veriler temizlenebilir (ör. 90 gün)

### 3.4 Saat/Zaman Dilimi
- Vakitler cihazın saat dilimiyle doğru gösterilmeli.
- Yaz saati / timezone değişimleri bildirim saatlerini bozmamalı (mümkün olduğunca).
- Kullanıcının cihaz saati yanlışsa:
  - Uygulama garanti veremez; kullanıcıya uyarı gösterebilir (opsiyonel).

## 4) Bildirim davranışı (ürün gereksinimi)

### 4.1 Bildirim türleri
- Her bir vakit için iki tip tetik:
  - Tam vakitte (offset = 0)
  - Öncesinde (offset = -X dakika)
- Kullanıcı her vakit için ayrı seçebilmeli.

### 4.2 Planlama politikası
- Bildirimler “yakın gelecek” için planlanır (örn 7 gün).
- Uygulama açılışında ve ayar değişimlerinde yeniden planlama yapılır.
- Çakışma/tekrar önleme:
  - Aynı vakit için aynı offset ile duplicate bildirim oluşmamalı.
- Lokasyon değişimi / kaynak değişimi:
  - Tüm eski planlar iptal + yeni planlar kur.

### 4.3 Sistem kısıtları (kabul)
- Desteklenen sürümler: iOS 17.0+ ve Android 7.0 (API 24)+. Sesli alarm iOS'ta yalnız 26.1+ (AlarmKit); eski iOS'ta alarm bölümü kapalıdır, kayıtlı alarmlar korunur ve cihaz güncellenince geri gelir (bkz. `docs/adr/0003`).
- iOS ve Android’in pil optimizasyonları nedeniyle bazı cihazlarda gecikme olabilir:
  - MVP kabul kriteri: “mümkün olan en güvenilir yerel planlama”.
  - İleri sürüm: platforma özel iyileştirmeler.

## 5) İzinler ve kullanıcı onayı (MVP’nin parçası)

İzin isteme prensibi: Bildirim ve alarm izinleri ile telefonun pil ayarı, konum seçildikten sonra ve ana ekrandan önce **tek bir izin ekranında** istenir. Sistem pencereleri art arda açılmaz; kullanıcı her satıra kendisi dokunur ve izin vermeden de "Devam" diyebilir.

- Ekran bir kez gösterilir. Güncelleyen kullanıcı da eksiği varsa bir kez görür. Uygulama bekleyen bir alarm için açıldıysa ekran sonraki açılışa kalır.
- Yalnız o telefonda gereken satırlar görünür: alarm satırı iOS'ta 26.1+ sürümde, Android'de izin kapalıysa; pil satırı ek uyutma sistemi olan markalarda (`BatteryAdvice`); "Otomatik başlatma" Xiaomi, Redmi ve POCO'da.
- Uygulama pil ayarını kendisi değiştiremez, ilgili listeyi açar. Otomatik başlatmanın durumu okunamadığı için satır, ayar ekranı açılınca tamamlanmış sayılır.

### 5.0 İlk kurulum varsayılanları
- Bildirimler (hepsi açık, her gün): altı vakitten güneş dışındakiler tam vaktinde; güneşten 30 dk, ikindiden 15 dk, yatsıdan 15 dk ve akşam öncesi kerahatten 15 dk önce.
- Alarm: her gün 07:00, **kapalı**. Alarm desteklemeyen iOS sürümünde eklenmez.
- Varsayılanlar bir kez oluşturulur; silinen geri gelmez, güncelleyen kullanıcının listesine dokunulmaz.

### 5.1 Bildirim izni (kritik)
- iOS: bildirim izni olmadan bildirim gönderilemez.
- Android: yeni sürümlerde bildirim izni gerekebilir.
  - Kural:
    - Kullanıcı “Bildirimleri Aç” eylemini yaptığında izin istenir.
    - İzin yoksa:
      - Ayarlar ekranında net uyarı + “İzin ver” / “Ayarlar’a git” aksiyonu.
    - İzin reddedilirse:
      - Bildirim planlanmaz, kullanıcıya durum açıklanır.

### 5.2 Konum izni (opsiyonel)
- MVP’de lokasyon manuel seçilebiliyorsa konum izni zorunlu değil.
- Eğer “Konumdan otomatik bul” eklenirse:
  - Konum izni yalnız o özellik tetiklenince istenir.
  - Reddedilirse manuel seçime geri düşülür.

### 5.3 Widget (MVP sonrası)
- Widget için genelde kullanıcıdan runtime izin değil, platform kurulum/entitlement gereksinimleri olur.
- Widget yoksa bu bölüm “ileride” olarak işaretlenir.

## 6) Ekranlar ve kullanıcı akışları (MVP)

### 6.1 İlk kurulum akışı
1. Uygulama açılır
2. Lokasyon seçimi ekranı (il/ilçe)
3. Ana ekran (bugünün vakitleri)
4. Kullanıcı isterse bildirim ayarlarına gider

### 6.2 Ana ekran
- Bugünün vakitleri listesi
- “Bir sonraki vakit” vurgusu (opsiyonel)
- “Son veri güncelleme zamanı”
- Kaynak: Awqat Salah API (Diyanet verisi etiketi)

### 6.3 Vakit takvimi ekranı
- En az 7 gün, tercihen 30 gün liste görünümü

### 6.4 Bildirim ayarları ekranı
- Global aç/kapat (opsiyonel)
- Vakit bazlı toggle
- Önceden bildirim için dakika seçimi
- İzin durumu görünür olmalı (izin yoksa CTA)

### 6.5 Ayarlar ekranı
- Lokasyon değiştir
- (İleriye hazırlık) Kaynak seçimi (şimdilik tek seçenek olabilir ama UI hazır)
- Basit tercih ayarları (tema/dil vb. sonra)

## 7) Hata senaryoları (beklenen davranış)
- API erişilemiyor:
  - SQLite cache varsa göster, yoksa “veri alınamadı” ekranı
- Lokasyon seçilmemiş:
  - Zorunlu onboarding’e yönlendir
- Bildirim izni yok:
  - Bildirim ayarı aktif edilemez / etkinleşmez; kullanıcıya açık anlat
- Veri parse değişti:
  - Uygulama crash etmemeli; hata log + kullanıcıya “güncelleme gerekiyor olabilir” benzeri mesaj

## 8) Modülerlik ve genişleme sınırları
- Yeni ülke/kaynak ekleme:
  - Uygulama içi “Provider” konsepti olmalı.
  - Türkiye (Diyanet) default; diğerleri sonradan eklenebilir.
- Yeni feature ekleme:
  - Bildirim, lokasyon, vakitler, ayarlar ayrı modüller/alanlar olarak düşünülmeli.
- Yerel saklama değişebilir:
  - Depolama motoru ileride değişse bile “iş kuralları” bozulmamalı.

## 9) Gizlilik ve veri prensipleri
- Kullanıcı verisi dışarı gönderilmez (MVP).
- Lokasyon bilgisi cihazda tutulur.
- İzin metinleri açık ve anlaşılır olmalı.

## 10) Kabul kriterleri (MVP “Done”)
- Kullanıcı lokasyon seçebiliyor ve bugünün vakitlerini görüyor.
- İnternet yokken daha önce çekilmiş vakitler görüntüleniyor (varsa).
- Kullanıcı seçtiği vakitlerde ve/veya X dk önce bildirim alabiliyor (izin verilmişse).
- Lokasyon değişince bildirimler doğru şekilde güncelleniyor (eski planlar iptal).
- Bildirim izni yoksa uygulama bunu düzgün anlatıyor ve kullanıcıyı doğru aksiyona yönlendiriyor.
- Yeni kaynak eklemek “teorik olarak” mümkün (tasarım buna kapalı değil).