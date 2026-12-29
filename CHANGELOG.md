# Değişiklik Günlüğü

Bu projedeki dikkate değer değişiklikler bu dosyada belgelenir.
Biçim [Keep a Changelog](https://keepachangelog.com/tr/1.0.0/) temellidir ve
proje [Semantic Versioning](https://semver.org/lang/tr/) kullanır.

## [1.1.1] - 2026-12-29

### Düzeltildi
- **QR alarmı kamera izni yüzünden kilitlenmiyor:** Kamera izni artık QR görevli alarm kaydedilirken isteniyor. Alarm çalarken izin yoksa ekranda açıklama ve izni verdiren ya da ayarları açan bir düğme çıkıyor; izin verilince kamera kendiliğinden başlıyor.
- **Kamera izni uyarısı:** Açık bir QR alarmı varken kamera izni kapalıysa Hatırlatıcılar ekranında uyarı görünüyor.
- **Flaş düğmesi her modda görünüyor:** QR okuyucudaki flaş düğmesi aydınlık modda karanlık odada, karanlık modda da aydınlık yerde seçilmiyordu; artık kendi zemininde duruyor.

## [1.1.0] - 2026-12-23

### Eklendi
- **İlk açılışta izin ekranı:** Konum seçildikten sonra bildirim ve alarm izni ile telefonun pil ayarı tek ekranda isteniyor; yalnız o telefonda gerekenler görünüyor ve izin vermeden de geçilebiliyor. Güncelleyen kullanıcı da eksik izni varsa ekranı bir kez görüyor.
- **Pil ayarı baştan yapılabiliyor (Android):** Samsung, Xiaomi, Huawei, Oppo ve benzeri telefonlarda pil kısıtlaması, Xiaomi, Redmi ve POCO'da ayrıca otomatik başlatma ilgili ayar ekranına götüren satırlarla soruluyor.
- **Hazır alarm:** Yeni kurulumda her gün 07:00 için kapalı bir alarm hazır geliyor; silinirse geri gelmiyor.

### Değişti
- **Varsayılan kerahat bildirimi:** Yeni kurulumda akşamdan 60 dakika önceki bildirimin yerine akşam öncesi kerahatten 15 dakika önce gelen bildirim var. Mevcut kullanıcıların bildirim ve alarm listesi değişmiyor.

## [1.0.2] - 2026-11-13

### Android
- **Kalıcı bildirim daha güvenilir yenileniyor:** Bildirim çubuğundaki "sıradaki vakit" satırı, pil yöneticisi bir yenilemeyi düşürse bile bir sonraki yenilemede ya da vakit alarmı çaldığında kendini toparlıyor; eski vakitte takılı kalmamalı.
- **Açık bildirimdeki boşluk daraldı:** Geri sayım ile vakit cetveli arasındaki gereksiz boşluk kalktı.
- **Pil uyarısı ayarlarda da görünüyor:** Samsung, Xiaomi ve benzeri telefonlarda "Bildirim çubuğunda sıradaki vakit" açıkken uygulama pil optimizasyonundan çıkarılmamışsa ayarın altında uyarı ve "Aç" düğmesi çıkıyor.

## [1.0.1] - 2026-11-12

### Düzeltildi
- **Sunucu bağlantısı:** Vakit sunucusu yeni adresine (`ezanvakti.ekrembulbul.com`) taşındı; eski adres kapandığı için 1.0.0 yeni vakit, konum araması, günün içeriği ve hutbe alamıyordu. Uygulama artık yeni adrese bağlanır.

## [1.0.0] - 2026-11-02

İlk mağaza sürümü: App Store'a ve Google Play kapalı teste gönderilecek derleme. İşlevler 0.33.0 ile aynıdır.

## [0.33.0] - 2026-11-02

### Eklendi
- **Tablet desteği:** iPad'de ve Android tablette ekranlar artık kenardan kenara gerilmez; içerik ortada, okunur genişlikte durur, zemin ekranı doldurur. Telefonda görünüm değişmedi.
- **Gizlilik politikasının tam metni:** Ayarlar → Gizlilik penceresindeki "Tam metni aç" düğmesi yayındaki politikayı uygulama içinde açar.

### Android
- Kamerası, GPS'i ya da pusulası olmayan tabletler de uygulamayı Google Play'de görebilir; bu donanımlar yalnız ilgili özellik için kullanılır.

## [0.32.1] - 2026-11-01

### Android
- **Durum çubuğunda kalan dakika:** Vakte son bir saat kala ekranın üstündeki küçük ikonda, uygulama ikonundaki hilalin içinde kalan dakika yazar ve her dakika azalır; vakit girince normal ikona döner.
- Kaydırılarak atılan sıradaki vakit bildirimi hemen değil, bir dakika sonra geri gelir (Android 14 ve sonrası; öncesinde bildirim atılamaz).

## [0.32.0] - 2026-11-01

### Eklendi
- **Tek seferlik alarm:** Alarmın tekrar bölümünde "Bir kez" seçeneği. Alarm yalnız sıradaki uygun güne kurulur, ne zaman çalacağı düzenleme ekranında yazar; çalıp bittikten sonra kendiliğinden kapanır. Yeniden açılırsa ya da düzenlenip kaydedilirse sıradaki uygun güne kurulur. Listede "Bir kez" olarak görünür; kapatırken "Yalnızca bu sefer" seçeneği çıkmaz.

### Android
- **Bildirime dokununca kaybolmuyor:** Sıradaki vakit bildirimine dokunup uygulamayı açınca bildirim siliniyor, ancak dakikalar sonra geri geliyordu.
- **Bildirim ve widget görünümü:** Bildirimde geri sayım küçüldü ve vakit saati artık kesilmiyor; açık görünümde vakitler büyüdü, altta boşluk kalmıyor. Ana ekran widget'larında boşluklar dengelendi; içerik tek blok halinde ortalanıyor, büyük widget'ta vakit saati büyüdü.
- **Sessiz vakitler:** "Sessiz pencereler" ekranı sadeleşti. Cuma sessizliği en üstte tek anahtar; her satır bugünün gerçek saat aralığını gösterir; yeni sessiz vakit önce düzenleme panelinde ayarlanıp eklenir.

## [0.31.1] - 2026-10-10

### Değişti
- iOS kilit ekranı widget'ında geri sayım büyüdü; süre bir bakışta daha kolay okunur.

## [0.31.0] - 2026-10-09

### Değişti
- **Widget'ta kerahat bir bakışta anlaşılır:** Kerahat sürerken widget'ın zemini bordoya kayar (açık temada da belirgin); küçükte kart dolu bordo, beyaz yazılı. Kerahat yaklaşırken zemin değişmez, kart turuncu dolgu ve kenarlıkla öne çıkar. Ortada sağ üstteki çip yerine üstte kenardan kenara bir bant gelir (kelime, saat aralığı, geri sayım).
- Küçük widget'ta tarih tek yerde: kerahat yokken altta gün adı ve tarih, kerahat kartı alt yuvayı alınca üst satırda konumla birlikte.

### Android (henüz yayında değil)
- Alarm düzeltmeleri: atlanan ya da kapalı alarm çalma servisini başlatmaz; işletim sisteminde kurulu olmayan alarm uzlaştırmada yeniden kurulur; yedek ve cihaz aktarımı yerel alarm durumunu taşımaz.

## [0.30.0] - 2026-10-08

### Değişti
- **Widget yeni tasarım:** Küçük ve orta ana ekran widget'ı yeni düzende. Küçükte alttaki kerahat şeridi kalktı; alt satırda gün adı ve hicri tarih, kerahat yaklaşırken ve kerahatte aynı yerde kerahat kartı (kelime, saat aralığı, geri sayım). Ortada kerahat penceresinde sağ üstte tarih yerine kerahat çipi; gün cetveli uygulamadaki renklerle, şimdiki an noktası 15 dakikada bir ilerler. Kerahatte zemin bordoya kaymaz; vakit adı ve sayaç bordo tona döner.

### Düzeltildi
- Arapça arayüzde kayan seçicilerde (saat biçimi, tema, sekmeler) seçim işareti ters taraftaki seçeneğin üstünde duruyordu.

### Android (henüz yayında değil)
- Ana ekran widget'ı (küçük ve orta, sola/ortaya/sağa hizalama) ve bildirim çubuğunda sabit "sıradaki vakit" satırı (kerahat çipi, açılınca cetvel ve vakitler; Ayarlar'dan kapatılabilir).
- Alarm ses seviyesi ve çalma süresi sınırı, sessiz aralıkta Rahatsız Etme, ses başına bildirim kanalı, kıble pusulası, alarm izinleri ve uyarıları; saat, saat dilimi ya da kesin alarm izni değişince alarmlar yeniden kurulur.

## [0.29.0] - 2026-10-01

### Eklendi
- **Günün ayeti, hadisi ve duası:** Ana sayfada vakit kutularının altında Diyanet'in günlük içeriği üç kart olarak; tam metin ve kaynak, her kartta paylaş, karta basılı tutunca kopyala. Yalnız Türkçe arayüzde görünür; içerik alınamazsa en son alınan (en çok 7 günlük) gösterilir.
- **Hutbe:** Araçlar'da Diyanet'in son 20 cuma ve bayram hutbesi. Türkçe hutbe uygulama içinde okunur (dipnotlar, yazı boyutu, kaynak bağlantısı, paylaş); İngilizce ve Arapça arayüzde Diyanet'in o dildeki PDF'i açılır. Hutbe günü ve bir gün öncesinde ana sayfada hutbe kartı.
- **Yakındaki camiler:** Araçlar'da; vakit konumunun ya da bulunduğun yerin çevresinde harita uygulamasında "cami" araması açar. iOS'ta harita uygulaması seçimi hatırlanır ve Ayarlar'dan değiştirilir. Koordinat yalnız harita uygulamasına gider.

### Sunucu
- Günlük içerik Diyanet'in tarihsiz ucundan Türkiye gününe göre alınıyor (00:05–06:05 arası saat başı, son 7 gün tutulur).
- Hutbeler Diyanet Haber ve Din Hizmetleri'nden alınıp `/v1/sermons` uçlarıyla yayımlanıyor (her gün 22:00, perşembe 17:00, cuma 11:30).

## [0.28.1] - 2026-10-01

### Değişti
- Kilit ekranı widget'ında vakit adı (Öğle, İkindi…) ana ekran widget'ındaki gibi büyük harf ve daha küçük yazılır; vakit saati ve geri sayım aynı kalır.

## [0.28.0] - 2026-09-29

### Eklendi
- **Vakit Takvimi ay ay:** takvim artık bugünden 30 günü değil seçilen ayı gösterir; oklarla bu yılın Ocak'ından gelecek yılın Aralık'ına gidilir. Açılışta bugün görünür, geçen günler soluk; paylaş ayın tamamını tek görsel olarak gönderir. Henüz yayımlanmamış ay için bilgi metni çıkar.
- Silme için basılı tutma menüsü (alarmlarda Kopyala / Sil; bildirim, konum ve sessiz aralıkta Sil) ve düzenleme ekranlarının altında kırmızı sil düğmesi (Alarmı sil, Bildirimi sil, Konumu sil, Aralığı sil). Silince "Geri al" çıkar; artık sessiz aralıklarda da.

### Değişti
- Kaydırarak silme kaldırıldı (alarmlar, bildirimler, konumlar, sessiz aralıklar); satırlarda yatay hareket yalnız sekme geçişidir.

### Düzeltildi
- "Sıradaki çalışa göre" sıralamada "Yalnızca bu sefer" ile atlanan alarm ya da bildirim en üste çıkıyordu; artık bir sonraki gerçek çalışına göre dizilir.
- Widget'taki kerahat şeridinin ikonu siyah kalıyor, koyu zeminde görünmüyordu; artık yaklaşırken turuncu, kerahatte beyaz.
- Konum listesinden çıktıktan sonra "Geri al" silinen konumu geri getirmiyordu.

### Kaldırıldı
- Ana sayfadaki "Sıradaki" kartı (yaklaşan bildirim ve alarm, atlama anahtarı, erteleme rozeti). Tek seferlik atlama ve erteleme Hatırlatıcılar ekranında aynen sürer.

## [0.27.1] - 2026-09-25

### Düzeltildi
- Aynı ilçe ikinci kez eklenince (ör. Ankara (Merkez) ile Ankara'daki GPS konumu ya da silinip yeniden eklenen konum) vakitler gelmiyor, ana ekran boş kalıyordu. 0.27.0'da takılan konum güncellemeden sonraki ilk yüklemede düzelir.

## [0.27.0] - 2026-09-25

### Eklendi
- **Konum ekleme yeniden:** il/ilçe araması sunucuda (`vakit-api`); kutu boşken büyük iller hemen listelenir, eşanlamlar alt satırda ("Kadıköy buna dahil"). "Konumumu kullan" cihaz koordinatını sunucuda en yakın ilçeye çözer ve onay bandıyla gösterir ("Vakitler Şile, İstanbul için gösterilecek — Onayla / Değiştir"). Türkiye dışı koordinat ve ağ hatası anlaşılır metinle bildirilir.
- Konum düzenlemede "İlçeyi değiştir" (kayıt kimliği ve özel ad korunur).
- Güncelleme sonrası ilk açılışta eski kayıtlar Diyanet ilçesine eşlenir; belirsiz/desteklenmeyenler için tek seferlik "Konumlarını doğrula" ekranı.
- Ayarlar > Bilgi: "İlçe koordinatları © OpenStreetMap katkıcıları".

### Değişti
- **Tek vakit kaynağı Diyanet İşleri Başkanlığı** (ADR 0006): vakitler kendi sunucumuzdan (`vakit-api`) ilçe-yıl dosyası olarak gelir ve Hicri tarihle birlikte önbelleğe alınır (şema 15); Aladhan hesabındaki mevsimsel ±1–2 dk fark biter. Hicri tarih cihazda hesaplanmaz; veri yoksa gösterilmez. Ramazan modu ve dinî gün bildirimleri aynı veriden beslenir.
- Konum artık bir Diyanet ilçesidir; koordinat yalnız kıble içindir (GPS'te cihazın, seçilmiş konumda ilçe merkezinin). GPS izleme yalnız ilçe değişince vakitleri yeniler; aynı ilçe içinde koordinat sessizce tazelenir.
- Ayarlar'da "Hesaplama" yerine "Vakit düzeltme": yalnız vakit başına ± dakika kaldı (mevcut düzeltme korunur). Veri kaynağı satırı "Diyanet İşleri Başkanlığı".
- Gizlilik özeti, ayarlar alt yazısı ve konum izni açıklamaları yeni akışa göre: sunucuya yalnız arama metni ve ~100 m'ye yuvarlanmış koordinat gider, saklanmaz.

### Düzeltildi
- Vakit düzeltmesi açıkken günün Hicri tarihi düşüyordu.

### Kaldırıldı
- Aladhan sağlayıcısı, Photon/OpenStreetMap adres araması, cihaz ters-geocode'u (`geocoding`), hesap yöntemi/İkindi mezhebi/yüksek enlem seçicileri ve ülkeye göre hesap varsayılanları.
- `hijri` paketi (tabular Hicri hesabı; Diyanet takviminden bir gün sapabiliyordu).

## [0.26.2] - 2026-09-23

### Değişti
- **Küçük ve orta widget'ta vakit ve geri sayım biraz yukarı alındı.** Kerahat şeridi görünmüyorken çizginin altındaki vakit satırı ile sayaç birlikte 4 pt yukarı çıktı; aralarındaki boşluk aynı kaldı. Kerahat şeridi varken yerleşim değişmedi.

## [0.26.1] - 2026-09-22

### Değişti
- **Küçük ve orta widget'ta vakit ile geri sayım birbirine yaklaştı.** Kerahat şeridi görünmüyorken vakit satırı ile altındaki sayaç arasındaki boşluk daraldı, açığa çıkan yer çizginin altına ve widget'ın alt kenarına eşit dağıldı. Kerahat şeridi varken yerleşim aynen kaldı.

## [0.26.0] - 2026-09-22

### Eklendi
- **Ertelenmiş alarmda geri sayım rozeti.** Alarm ertelendiğinde Alarmlar listesindeki satırda ve ana ekrandaki Sıradaki kartında anahtarın yerinde "ERTELENDİ" + dakika:saniye sayacı görünür; alt metin yalnız çalma saatini yazar.
- **Ertelenmiş alarma dokununca seçim ekranı.** Satıra ya da rozete dokunmak ara ekranı "Alarm ertelendi" kipinde açar: büyük geri sayım ve çalma saati, Görevi yap / Ertele (görevsiz alarmda Alarmı kapat / Ertele), sağ üstte X ile hiçbir şeyi değiştirmeden çıkış. Erteleme dolup alarm çalar ve durdurulursa açık ekran kendiliğinden durduruldu kipine döner.

### Değişti
- **Anahtar artık görev ekranına götürmüyor.** Ertelenmiş alarmda anahtarın yerini rozet alır; görev borcu olup ertelenmemiş alarmda anahtar ve tek seferlik atlama anahtarı gri kalır (ekran zaten kendiliğinden açılır). Silme aynen.
- **Yeniden erteleme uygulanıyor.** Erteleme sürerken ikinci "Ertele" iki platformda da sessizce yok sayılıyordu; artık yeni çalma anı şimdi + süre olur ve hak bir eksilir. Hak yoksa ya da görevli alarmda 60 dakikalık zincir tavanına sığmıyorsa düğme çıkmaz.

### Düzeltildi
- Erteleme yeniden denemesi (zamanlayıcı kuruldu, eski kaydın temizliği patladı) ikinci erteleme sayılmıyor.

## [0.25.1] - 2026-09-21

### Değişti
- **iOS widget'ta kerahat şeridi daha yüksek** (26 → 32 pt); yazı aynı. Üstteki vakit satırı ve sayaç şeride göre yeniden eşit aralıklanır.

## [0.25.0] - 2026-09-21

### Değişti
- **iOS widget'ta alt blok boşlukları göze eşit.** Çizgi ile vakit satırı, vakit satırı ile sayaç, sayaç ile alt kenar (kerahatte şerit) arasındaki boşluklar rakamların gerçek sınırından ölçülüp eşit dağıtılıyor; kutudan ölçülünce sayaç yukarıda, alt boşluk geniş duruyordu. Orta boyda vakit listesi aynen.
- **Kerahat şeridi bir tık büyüdü (15 pt)** ve yaklaşırken "Kerahate", kerahatte "Kerahat" yazıyor; "Kerahat 09:41" kerahatin sürdüğü gibi okunuyordu. Uygulama eski sürümdeyse widget yine Türkçe "Kerahate" yazar.
- **Kilit ekranı widget'ında** vakit adı ve saati büyüdü (17 pt), sayaçla arası açıldı.
- **Ana ekranda "SONRAKİ AKŞAM" etiketi** saatten bir tık küçük (14 pt) ve saatle aynı taban çizgisinde; ortalanınca yukarıda duruyordu.
- **Ana ekranda kerahate yaklaşırken bant** "Kerahate 13:41" yazıyor ve ilerleme çubuğu yok; bant biraz kısaldı. Kerahatte bant aynen, çubuklu.

## [0.24.0] - 2026-09-20

### Değişti
- **Ana ekranda kerahat bandı sayacın altına indi.** Tarih satırıyla sayacın arasına girmiyor; "Kerahat" yazısı ve dk:sn sayaç aynı puntoda ve daha büyük. Sayacın altındaki "Akşam vakti 19:23" satırı kalktı; saat üstteki etikete taşındı: "SONRAKİ  AKŞAM · 19:23", saat etiketten büyük.
- **iOS widget'ta kerahat bilgisi alt şeritte.** Üstteki kerahat çipi kalktı; tarih, hicri tarih ve konum kerahatte de üç satır olarak kalıyor. Kerahate yaklaşırken ve kerahatte widget'ın alt kenarına dayanan tam genişlik şerit çıkar ("Kerahat" + sayaç; yaklaşırken turuncu, kerahatte bordo). Üst ve alt kenar boşluğu daraldı (12 pt); vakit satırı ve sayaç kerahat yokken çizgi ile alt kenar arasında, kerahatte çizgi ile şerit arasında ortalı. Orta boyda vakit listesi şeridin üstünde biter.

## [0.23.1] - 2026-09-20

### Değişti
- **Widget dikey hizası (küçük ve orta).** Alt blok (vakit adı, saati ve sayaç) çizgi ile widget'ın görünen alt kenarı arasında tam ortalı; iOS'un kenar boşluğu hesaba katıldığı için blok artık yukarıda kalmıyor. Vakit satırı ile sayaç arası açıldı (8 pt); bitişik duruyordu. Üst blok ve vakit listesi aynen.

## [0.23.0] - 2026-09-20

### Değişti
- **Kerahat bandı ve widget çipi sadeleşti.** İkisi de yalnız "Kerahat" yazar; yanında saniyesi akan dk:sn sayaç — yaklaşırken başlangıca, kerahatte bitişe sayar. Başlangıç saati, "vakti" ve "bitiş" metinleri kalktı. Yaklaşırken turuncu çerçeve, kerahatte bordo dolgu. Büyük sayaç değişmedi, sıradaki vakte sayar. Bant büyük metin ölçeğinde taşmaz; satır sığmazsa küçülür.
- iOS widget'ta alt blok (vakit adı, saati ve sayaç) çizgi ile alt kenar arasında dikeyde ortalı; altta boş şerit kalmıyor.

### Düzeltildi
- Ertelenmiş alarmda görev başlatılamıyordu: ertelemedeyken alarmı kapatma/atlama görev ekranına gider, görev cihazda reddedilip "tekrar dene" çubuğu çıkıyordu. Artık erteleme sırasında görev başlar ve ertelemeyi erken bitirir.

### Teknik not
- Xcode 27 ile iOS derlemesi: eklenti pod'ları podspec'lerindeki eski iOS tabanıyla (9.0–14.0) geldiğinden Xcode 27 derlemeyi hata ile kesiyordu; pod'lar uygulamanın tabanına (17.0) çekildi.

## [0.22.1] - 2026-09-15

### Değişti
- **Kilit ekranı widget'ında geri sayım geri geldi.** Yalnız Always-On ekranda görünmez (orada yanlış akıyordu); yeri korunduğu için başlık ekran uyanınca zıplamaz.

### Düzeltildi
- Ana ekran üst çubuğunda ayarlar düğmesi sağa yaslı değil, takvim ve kerahat ikonlarıyla eşit aralıklı.
- iOS widget'ta geri sayım seçilen hizaya uyar; sola yaslı kalıyordu.
- iOS widget'ta hicri ay adı çeviri erişilemeden yazıldığında İngilizce çıkıyordu; artık Türkçe.

## [0.22.0] - 2026-09-15

### Eklendi
- **Kerahat bandı (ana ekran).** Tarih satırının altında tam genişlik bant: kerahate 30 dakika kala çerçeveli "Kerahat 18:38'de başlar · 14 dk" (çubuk uyarı penceresinin geçen kısmını gösterir), kerahat girince dolgulu "Kerahat vakti · bitiş 19:23 · 33 dk" (çubuk aralığın geçen kısmı). Kerahatte sayaç kerahat rengine döner ve arkasında hafif parıltı belirir; hedefi yine sıradaki vakit. Sayacın altındaki eski satır ve bordo kart kalktı.
- **Üst çubukta GPS ikonu ve takvim kısayolu.** Konum cihazdan geliyorsa adın önünde hedef ikonu; takvim düğmesi vakit takvimini açar.
- **Kıble: daha hassas hizalanma ve onay efekti.** Hizalı sayılma payı ±2,5° (çıkış eşiği 4°, titreme yapmaz); hizalanınca halka, ibre ve metin onay rengine döner, kadran parıldar. Kadran çentikli, ibre gölgeli ok; ±180° sınırında en kısa yoldan döner.

### Değişti
- **iOS küçük ve orta widget yeni düzende.** Üstte ortalanmış tarih, hicri tarih ve konum; altında belirgin çizgi; altta vakit adı ile saat yan yana, geri sayım altında ince puntoda. Orta boyda vakit listesi genişledi. Kerahat yaklaşırken üst bloğun başına çerçeveli "Kerahat 18:38" şeridi gelir ve tarih satırı kısalır; kerahatte şerit dolgulu olur ("Kerahat vakti" / "Kerahat · bitiş 19:23") ve zemin bordo tona kayar. Şeritte canlı dakika yok. Varsayılan hiza ortalı; elle seçilmiş hiza korunur.
- **Takvim alt gezinmeden çıktı.** Aynı vakit verisinin ikinci görünümü olan takvim, Vakitler üst çubuğundaki düğmeden ve Araçlar'daki "Vakit takvimi" satırından açılır. Hatırlatıcılar ekranı Alarmlar segmentiyle açılır.
- **Alarm görevi seçilince zorluk / kayıtlı QR listesi hemen açılır.** Ek satırlar görev satırının altında gözden kaçıyordu; yerinde kalır, sonradan da değiştirilebilir.
- **Kilit ekranı dikdörtgen widget'ı yalnız sıradaki vakti ve saatini gösterir** (dikeyde ortalı). Kilitli cihazda sistem sayacı doğru akmadığından geri sayım kaldırıldı.

### Kaldırıldı
- Yuvarlak kilit ekranı widget'ı: halkası da kilitli cihazda yanlış akan sayaca dayanıyordu.

### Düzeltildi
- Erteleme ayarının Türkçe etiketinden "(snooze)" kalktı.

## [0.21.1] - 2026-09-11

### Değişti
- **Seçici alt sayfası** (bildirim "Ne zaman?", alarm ses/görev/zorluk) artık durum çubuğunun altına girmiyor: üst güvenli alan korunur, yükseklik ekranın %75'i ile sınırlıdır, sürükleme tutamacı var; dışına dokununca seçim yapmadan kapanır.
- Ana ekrandaki "Sıradaki" kartında etiket orta satırda daha büyük; gün/saat/kalan süre en altta (hatırlatıcı satırıyla aynı düzen).

### Düzeltildi
- **Durdurulmuş alarmın "hayalet" tekrar çalması (iOS).** Cihaz uyanmayınca ana kayıt geç tetiklenip +5 dk yedeğiyle üst üste çalıyor; kullanıcı üstteki alerti durdurunca diğeri kilit ekranında görünmeden "çalıyor" kalıyor ve iOS onu ileride (11 Eylül'de 45 dk sonra, kerahat anında) yeniden gösteriyordu. Artık bir kayıt durdurulunca aynı alarmın çalan tüm kayıtları susturulur; görev bitince ve her uzlaştırmada zinciri bitmiş alarmın bayat alerti durdurulur.

## [0.21.0] - 2026-09-10

### Eklendi
- **Matematik görevinde dört zorluk seviyesi.** Kolay (1 soru, iki haneli ± tek haneli), Orta (2 soru, iki haneli ± iki haneli), Zor (3 soru, iki haneli × tek haneli), Ekstrem (3 soru, iki haneli × iki haneli). Alarm düzenlemede görev Matematik iken "Zorluk" satırı; mevcut alarmlar Kolay olarak kalır. Ara ekrandaki görev özeti seviye adını yazar.
- **Kerahat yaklaşıyor uyarısı.** Kerahat başlangıcına 30 dakika kala ana ekranda sayacın altında "Kerahat 19:41 · 20 dk" satırı; iOS small ve medium widget'ta da yaklaşırken "Kerahat · 28:13", kerahat girince "Kerahat vakti · bitiş 20:26" satırı. Widget payload şeması 4 (kerahat aralıkları uygulamadan gelir).

### Değişti
- **Matematik görevi ekranda tuş takımıyla çözülür.** Sistem klavyesi ve kaydırma kalktı; 1-9, geri, 0 ve onay tuşları kalan alanı doldurur. Yanlış cevapta girdi temizlenir.
- **Bildirim ekleme/düzenleme tam sayfa.** Alt sayfa büyüdükçe kapanmaz olmuştu; bildirim artık alarm sayfası gibi açılır. Vakit ve "türetilmiş vakit" çipleri yerine tek "Ne zaman?" seçicisi: namaz vakitleri ve hesaplanan vakitler iki grupta, her seçeneğin yanında bugünkü saati; hesaplanan nokta seçilince formülü ("Akşam vaktinden 45 dk önce"), anlamı ve bugünkü saati gösterilir; altta "Sıradaki: yarın 04:12" önizlemesi.
- Hatırlatıcı satırında etiket daha büyük ve kendi satırında; sonraki zaman ve kalan süre altında tek satırda.

### Düzeltildi
- **Alarm düzenlenince "Kurulamadı" çıkması ve eski saatin çalmaya devam etmesi (iOS).** AlarmKit var olan kaydı aynı kimlikle güncellemeyi reddediyor ("duplicate ID"); değişen kayıt artık yeni kimlikle kurulup eskisi kaldırılıyor. Kapat/aç geçici çözümü gerekmiyor.

## [0.20.1] - 2026-09-09

### Düzeltildi
- Alarm listesi artık vakit verisi beklenmeden yüklenir; Hatırlatıcılar ekranı açılışta alarmları depodan tazeler. Ağ yavaşken sekme boş görünmüyor.
- Tema, cihazın gece/gündüz tercihini yapı (build) sırasında değil sistem bildirimiyle izliyor; ilk karede yanlış parlaklık ve debug'daki framework uyarısı giderildi.

## [0.20.0] - 2026-09-09

### Değişti
- **AlarmKit olmayan cihazlarda (iOS 26.1 altı) alarm bölümü kapalı.** Uygulama iOS 17.0+ ile yayınlanmaya devam eder; vakitler, bildirimler ve widget çalışır. Alarmlar sekmesi yalnız "iOS 26.1 gerekir" bilgi kartını gösterir, alarm kurulamaz, ana ekran alarm listelemez. Kayıtlı alarmlar silinmez; cihaz güncellenince geri gelir. Önceden alarm kurulabiliyor ama çalmıyordu ve her açılışta planlama hatası üretiyordu.
- Desteklenen sürümler belgelendi: iOS 17.0+ (sesli alarm iOS 26.1+), Android 7.0 / API 24+.

## [0.19.0] - 2026-09-09

### Eklendi
- **Alarm sesi kademeli yükselebilir (Android).** Alarm başına açılan ayarla ses %20'den başlayıp 5 saniyede tam sese çıkar; sistemin alarm ses seviyesine dokunulmaz. iOS'ta AlarmKit ses seviyesi API'si vermediği için ayar gösterilmez.
- **QR okuyucularda flaş düğmesi.** Hem görev sırasında hem kod eklerken; flaşsız cihazda düğme çizilmez.
- **Görevsiz alarma karşılama ekranı.** Alarm durdurulunca alarmın adı, saati, sıradaki vakit ve kalan süre gösterilir; tek "Tamam", erteleme hakkı varsa "Ertele". Dokunulmazsa kendini kapatır.
- Mimari karar kayıtları (`docs/adr/`): alarm zinciri, durdurma kapısı, platform alarm modelleri, vakit hesabında tek kaynak, bildirim planlaması.

### Değişti
- **iOS kilit ekranındaki "Görevi aç" düğmesi kaldırıldı.** "Durdur" önce arka planda kaydı yapar, sonra uygulamayı öne getirmeyi dener; kilitli telefonda kayıt korunur, uygulama kilit açılınca ya da sonradan açıldığında görevi gösterir. Eski build'in kurduğu düğmeli alarm kayıtları ilk açılışta yenilenir.
- **Görev borcu duran alarm kapatılırken görev ekranı açılır.** Ertelenmiş görevli alarmın anahtarı artık kilitlenmiyor; listeden kapatma ve tek seferlik atlama görev ekranına uğrar, görev yapılır ya da acil çıkış kullanılırsa kapatma uygulanır. Silme kapsam dışı.

## [0.18.0] - 2026-09-08

### Değişti
- **Kilit ekranındaki görev aksiyonu ayrıldı.** “Durdur” görev durumunu arka planda kaydeder; “Görevi aç” uygulamayı açar. Görevsiz, ertelemeli alarmlarda “Alarmı aç” kullanılır.
- Alarm planı yenilenirken değişmeyen kayıtlar korunur. Yakın ana alarmlar, ileri günlerden ve beş dakikalık yedeklerden önce planlanır.
- Kalıcı native alarm günlüğü, planlama ve görev hatalarını sınırlı bir geçmişte tutar.

### Düzeltildi
- Kilitli iPhone'da uygulama açılamadığı için görev durumunun kaybolduğu durdurma akışı düzeltildi.
- Süresi geçmiş ertelemeden sonra alarmın geçmiş bir saate tekrar kurulması engellendi.
- Silinen veya kapatılan alarmın ana, yedek ve erteleme kayıtlarının temizlenmesi; gecikmiş işlemlerin alarmı geri açmaması sağlandı.
- Yeni görev alarmı kurulamazsa mevcut yedekler korunur. Temizlik hatası sonrası yeniden deneme ek erteleme hakkı tüketmez.
- Birden fazla alarmın görev, etiket ve erteleme durumları ayrı tutulur; eski görev ekranı yeni günün alarmını kapatamaz.
- Vakit verisi kısmi geldiğinde eksik günlerin mevcut alarm kayıtları korunur; tek seferlik atlama ve haftalık tekrar devamlılığı düzeltildi.

## [0.17.0] - 2026-09-08

### Değişti
- **Kerahat durumu ilk bakışta görünür.** Aktif kerahatte ana sayaç bordo bir alanda, büyük başlık ve yaklaşık bitiş saatiyle gösterilir. Ayrıntılar üst çubuktaki kısayoldan açılır.
- **Alt navigasyon yenilendi.** Sekme adları kesilmeden gösterilir; seçili alan hafif kenarlıklı, renkli bir vurguyla kayar. Büyük metinde iki sıralı düzen kullanılır.
- Alarm ve bildirim listelerinde sıralama değişince satırlar yeni konumlarına kayarak geçer; hareket sırasında satır kimliği ve düzenleme durumu korunur.
- Sayaç altındaki bilgiler tüm vakitlerde “İmsak vakti”, “Güneş vakti” gibi ifadelerle gösterilir. Ramazan alt bilgileri iftar ve imsak hedeflerini doğru adlandırır.

### Düzeltildi
- Ana ekranda kaydırma sınırındaki geri sekme ve büyük metin taşmaları giderildi.
- Navigasyon düğmelerinde üst üste çalışan dokunma ve seçim animasyonları sadeleştirildi.

## [0.16.0] - 2026-09-07

### Eklendi
- **Görevli alarmlar için native görev zinciri.** Alarm çalıştığında görev durumu ve durdurma akışı iOS AlarmKit ve Android native katmanında korunur.
- Alarm kimliği, tekrar bilgisi ve görev zinciri uygulama yeniden açıldığında ve sistem yeniden başlatıldığında korunur.

### Düzeltildi
- Alarm kimliği her çalıştırmada aynı kaynağı korur; erteleme ve durdurma akışlarında görev oturumu kopmaz.
- Geçersiz vakit saati girdileri yalnızca ilgili ızgara aralığında değerlendirilir.

## [0.15.0] - 2026-09-07

### Eklendi
- **Ramazan imsakiye görünümü.** Takvim sekmesi Ramazan boyunca tam ayın imsak ve iftar çizelgesini gösterir; tablo paylaşılabilir.
- **Kerahat vakitleri.** Ana ekranda güneş doğuşu, zeval ve akşam öncesi kerahat aralıkları açıkça gösterilir.
- İmsakiye ve kerahat verileri konuma göre yenilenir, cache ile çevrimdışı kullanımda korunur.

### Değişti
- Vakit takvimi, imsakiye görünümünde daha kompakt ve okunabilir bir düzene alındı.

## [0.14.0] - 2026-09-06

### Değişti
- **Alarm ve bildirim zamanları daha görünür.** Hatırlatıcı satırlarında günler, ana zaman kuralı, görev ve ikincil bilgiler önem sırasına göre gösterilir.
- Ana ekranda zaman kuralı öne çıkarıldı; özel etiket ayrı ve daha küçük gösterilir.
- Dakika süreleri saat ve gün birimleriyle yerelleştirilmiş biçimde gösterilir.

### Düzeltildi
- Bozuk ya da negatif kalıcı süre değerleri güvenli varsayılana düşürülür; bildirim payload'ları ve ekranlar aynı süre kuralını kullanır.

## [0.13.0] - 2026-09-06

### Eklendi
- **Ana sekmeler arasında kaydırarak geçiş.** Vakitler, Takvim, Hatırlatıcılar ve Araçlar sekmeleri arasında yatay kaydırma yapılabilir; seçili sekme, geri tuşu ve kısayollar senkron kalır.

### Düzeltildi
- Hatırlatıcı satırları üç satırlı düzene alındı: etiket, sıradaki zaman ve tekrar/durum bilgisi daha okunaklı ayrıldı.
- Satır silme ile sıralama hareketleri ayrıldı; RTL gezinme göstergesi düzeltildi.

## [0.12.0] - 2026-09-06

### Eklendi
- **Hatırlatıcı listeleri düzenlenebilir.** Alarmları ve bildirimleri ayrı listelerde adlarına, sıradaki çalma zamanına veya özel sıraya göre görüntüleyebilirsin.
- Alarmlar artık basılı tutularak kopyalanabilir; çalma saati, vakit farkı ve tekrar günleri listede ayrı gösterilir.

### Düzeltildi
- Bildirim ve alarm planlaması birbirinden ayrıldı; bildirim planlama hatası alarm planlamasını durdurmuyor.
- Gece yarısını aşan ve tekrar günü seçilmiş bildirimlerin çalma zamanı ile gün filtresi aynı kuralları kullanıyor.

## [0.11.7] - 2026-09-05

### Düzeltildi
- **Uygulama koyu temaya alınınca ana ekran widget'ı açık kalıyordu.** Widget yalnızca telefonun görünümünü izliyordu; uygulamanın Görünüm > Tema seçimi (koyu/açık/sistem) ve "vakte göre renk" kapalıyken seçilen sabit palet widget'a hiç iletilmiyordu. Artık uygulama hangi görünümdeyse widget da o görünümde: koyu/açık seçimi cihaz temasından bağımsız uygulanır, sabit palet seçildiyse widget de o paletle çizilir. Çalar ekran zaten bu ayarları izliyordu; widget aynı davranışa getirildi.

### Teknik not
- Görünüm ayarı App Group'a ayrı bir anahtarla (`ezanvakti_appearance`, tek JSON) yazılıyor; `ThemeController` her değişimde ve açılışta yayınlıyor. Açılıştaki yayın, temayı bu sürümden önce seçmiş kullanıcıları ayara dokunmadan düzeltiyor. Yayın hatası ayar kaydını bozmaz, yalnızca loglanır.
- Widget tarafında `WidgetAppearance` (`ios/WidgetCore/`) payload'ı çözüyor: eksik ya da bozuk kayıt kurulum varsayılanına düşer, tanınmayan tek bir değer yalnızca kendi alanını düşürür. Kilit ekranı aileleri değişmedi; orada rengi sistem belirliyor.
- Testler: Dart'ta `ThemeController` yayın davranışı ve payload içeriği, Swift'te `WidgetAppearanceTests` (çözümleme ve geri düşme).

## [0.11.6] - 2026-09-05

### Düzeltildi
- **Ana ekranda uygulama adı boşluksuz görünüyordu** ("EzanVakti&…"). iOS ikonun altındaki etiketi ~12 karaktere sığdırmak için önce boşlukları kırpıyor, sonra "…" ekliyor; "Ezan Vakti & Alarm" 18 karakter olduğu için bu yola giriyordu. Ana ekran adı kısaltıldı: **Ezan & Alarm** (İngilizce "Prayer & Alarm", Arapça "الصلاة والمنبه"). App Store'da görünen tam ad değişmedi.

### Teknik not
- `CFBundleName` ve App Store Connect'teki ad korundu; yalnızca `CFBundleDisplayName` kısaltıldı. Üç `.strings` dosyasına da neden kısa tutulması gerektiği yorum olarak yazıldı.
- `.claude/settings.local.json` ve `.claude/worktrees/` `.gitignore`'a alındı — yerel ayarlar ve geçici worktree dizinleri versiyonlanmamalı.

## [0.11.5] - 2026-09-04

### Düzeltildi
- **Eski sürümden güncelleyenlerde uygulama açılış ekranında kalıyordu.** 0.5.5 (veritabanı şeması v8) yüklü bir telefona 0.11.x geldiğinde şema yükseltmesi hata veriyor, uygulama hiç başlamıyordu. Yükseltme adımları azalan sırada yazılmıştı: v11 adımı, henüz eklenmemiş olan `sound_id` sütununu okumaya çalışıyordu. Temiz kurulumlarda ve tek adımlık güncellemelerde görülmediği için gözden kaçmıştı.

### Teknik not
- `_onUpgrade` blokları artan sıraya alındı; v12 adımı v13'ün tablosunu da oluşturduğu için ikinci kez çalışıp "table fasting_log already exists" veriyordu, o çift çağrı da kaldırıldı.
- v8 → v13 yükseltmesini uçtan uca çalıştıran testler eklendi (`test/storage/schema_migration_test.dart`): veriler korunuyor mu, sütunlar oluşuyor mu, kaldırılmış alarm sesi temizleniyor mu. Ayrı bir test blokların artan sırada durduğunu kaynak koddan doğruluyor.
- Test için `sqflite_common_ffi` dev bağımlılığı eklendi; şema yükseltmesi artık cihaz olmadan doğrulanabiliyor.

## [0.11.4] - 2026-09-04

### Değişti
- **Sessiz pencereler artık yalnızca Android'de.** iPhone'da bir uygulama telefonu sessize alamıyor; ayar orada yalnızca uygulamanın kendi bildirimlerini susturuyordu, yani "Cuma namazında telefonum sussun" beklentisini karşılamıyordu. iOS'ta Ayarlar'daki satır kaldırıldı ve pencereler hiç okunmuyor. Android'de aynen çalışmaya devam ediyor.
- Sessiz pencere açıklaması güncellendi: artık iPhone'a atıf yok, ayarın telefonun zil profiline ve alarmlara dokunmadığı yazıyor.

### Teknik not
- `NotificationScheduler` yeni bir `quietWindowsEnabled` bayrağı taşıyor (varsayılan `Platform.isAndroid`); iOS'ta sessiz pencereler depodan hiç okunmuyor. Platform ayrımını iki test kilitliyor.
- `notification_sound_test.dart` sabit bir tarihe (2026-09-04 Cuma) dayanıyordu ve o günün öğle vakti geçince kırılıyordu; fixture artık "öğlesi gelmemiş ilk Cuma"yı kendisi buluyor.

## [0.11.3] - 2026-08-31

### Değişti
- **Uygulama içindeki dil seçimi kaldırıldı.** Uygulama artık telefonun diline uyar ve değiştirilemez. Telefon Türkçe/İngilizce/Arapça ise arayüz o dilde, başka bir dilse İngilizce olur.
- **Uygulama adı, izin metinleri, widget galerisi ve Siri komutları da çevrildi.** Ana ekrandaki uygulama adı, konum/kamera/alarm izin diyalogları, widget galerisindeki açıklama ve "sıradaki vakit" sesli komutu artık telefonun dilinde geliyor.
- **Tarihler cihaz diline göre yazılıyor.** Gün ve ay adları sabit Türkçe biçimlendirmeyle basılıyordu; İngilizce/Arapça telefonda da Türkçe görünüyordu.
- Hesaplama yöntemlerindeki Türkçeleştirilmiş yer adları uluslararası yazımına çekildi ("Mekke" → "Makkah", "Kuveyt" → "Kuwait"). Kurum adları özel isim olduğu için çevrilmiyor.

### Düzeltildi
- Ekranlarda kalan son sabit Türkçe metinler çevrildi: alarm düzenleme bölüm başlıkları, alarm durdurma ara ekranı, görev ekranlarındaki düğmeler, QR tarayıcı, hata ekranındaki "Yeniden Dene", konum ekranlarındaki kaydet/geri düğmeleri ve konum türü etiketleri.

### Teknik not
- iOS tarafında `tr/en/ar.lproj` altında `InfoPlist.strings`, `Localizable.strings` ve `AppShortcuts.strings`; Android tarafında `values-tr/` ve `values-ar/` eklendi. Taban dil (çevirisi olmayan cihazlar için) İngilizce.
- Sabit Türkçe metin testi artık yalnızca Türkçe'ye özgü harflere değil, ASCII yazılan Türkçe kelimelere de bakıyor — "Ayarlar", "Kaydet", "dk" gibi sızıntılar bu yüzden gözden kaçmıştı. Log çağrıları taramadan muaf.

## [0.11.2] - 2026-08-31

### Değişti
- **Uygulamada tek bir sabit Türkçe metin kalmadı.** Görev ekranları (matematik, sallama, QR), acil çıkış, alarm durdurma, hatırlatıcı ekleme, hesaplama ayarları, konum ekranları, hata ve bilgi mesajları — hepsi üç dilde.
- **Hicri ay adları ve dini gün adları çevrildi.** Arapça'da ay adları kendi yazımıyla (رمضان, شعبان), İngilizce'de yerleşik karşılıklarıyla (Ramadan, Sha'ban) görünüyor.
- **Acil çıkışta yazılacak cümle artık kendi dilinde.** Önce sabit Türkçe cümle isteniyordu; İngilizce ya da Arapça arayüzde bu anlamsızdı.
- Hesaplama yöntemi adları uluslararası yazımlarına çevrildi ("Karaçi" → "Karachi", "Körfez Bölgesi" → "Gulf Region"). Diyanet İşleri Başkanlığı kurum adı olduğu için olduğu gibi kalıyor.

### Düzeltildi
- Vakit adları, ikon seçimi ve gün dilimi paleti artık **ada değil kimliğe** bakıyor. Çeviri gelince bu eşleşmeler sessizce bozulacaktı.

### Teknik not
- Bir test artık `lib/` altında sabit Türkçe metin kalmadığını sürekli doğruluyor; yeni ekranlarda çeviri unutulursa test kırılıyor.
- Kullanılmayan çevrimdışı durum mesajları ve ölü etiket metotları kaldırıldı.

## [0.11.1] - 2026-08-31

### Düzeltildi
- **Desteklenmeyen cihaz dilinde artık İngilizce kullanılıyor.** Önce Arapça'ya düşüyordu (desteklenen diller listesi alfabetikti).
- Uygulama içinde bir dil seçtiysen **bildirimler de o dilde** geliyor; önce cihaz dilini kullanıyordu.

### Eklendi
- **Widget ve Siri kısayolu artık uygulamanın dilinde.** Metinler widget'a uygulamayla birlikte gönderiliyor (snapshot v3), böylece uygulama içinde seçtiğin dil cihaz dilinden farklı olsa bile widget ona uyuyor.
- **Konum ekranları çevrildi:** konum listesi, konum ekleme (arama ve GPS) ve konum düzenleme.

### Teknik not
- Widget'ta vakit eşleşmesi artık ada değil dile bağlı olmayan bir anahtara bakıyor; adlar çevrildiğinde gün dilimi paleti bozulmuyor.

## [0.11.0] - 2026-08-31

### Eklendi
- **Ramazan modu.** Ramazan boyunca ana ekrandaki sayaç sıradaki vakit yerine **iftara** (gündüz) ya da **sahurun bitişine** (imsaktan önce ve akşamdan sonra) sayar. Takvim sekmesi "Ramazan İmsakiyesi" adını alır.
- **Sahur ve iftar hatırlatmaları.** Ramazan'ın ilk gününde bir kez sorulur; kabul edersen normal bildirim satırı olarak eklenir — Hatırlatıcılar listesinde görünür ve silinebilir. Gizli otomatik bildirim yok, yılda bir kez sorulur.
- **Oruç takibi.** Ramazan'da Namaz takibi ekranında oruç ızgarası (tuttum / kaza / muaf) ve kaza orucu sayacı.
- Ramazan modu Ayarlar'dan kapatılabilir.

### Bilinen sınır
- Ramazan'ın başlangıcı hicri takvimden hesaplanır; Diyanet ilanından bir gün sapabilir. Sayaç ve imsakiye o günün gerçek vakitlerinden hesaplandığı için içerik doğru kalır.
- Widget'ta Ramazan'a özel görünüm yok; widget sıradaki vakti göstermeye devam eder.

## [0.10.0] - 2026-08-31

### Eklendi
- **Üç dil: Türkçe, İngilizce, Arapça.** Ayarlar > Genel > Dil'den seçiliyor; "Sistem" seçilirse cihaz dili kullanılır, desteklenmeyen bir dilde Türkçe'ye düşer.
- **Arapça'da sağdan sola yerleşim (RTL).** Oklar, kenar boşlukları ve hizalamalar yöne göre dönüyor.
- Bildirim metinleri de çevrildi: uygulamayı açmadan gelen bildirimler seçili dilde geliyor.

### Bilinen sınır
- Çeviriler tarafımızdan yapıldı; Arapça metinler için anadili Arapça olan bir gözden geçirme faydalı olur.
- Widget ve Siri kısayolu metinleri henüz Türkçe (iOS tarafında ayrı bir çeviri dosyası gerekiyor).
- Konum ekranları ve bazı hata mesajları henüz Türkçe.

## [0.9.0] - 2026-08-31

### Eklendi
- **Araçlar sekmesi.** Alt gezinmede dördüncü sekme: Vakitler · Takvim · Hatırlatıcılar · Araçlar.
- **Kıble pusulası.** Kâbe yönü konumundan hesaplanıyor, cihazın pusulası gerçek kuzeye göre okunuyor. Kıbleye dönünce titreşimle haber veriyor; pusula kalibrasyon isterse uyarı çıkıyor.
- **Namaz takibi ve kaza sayacı.** Son yedi günün ızgarasında her vakte dokunarak "kıldım → kaza → boş" arasında geçiş yapılıyor; ayrıca vakit başına kaza sayacı var. Seri/rozet yok — defter gibi, oyun gibi değil.
- **Zikirmatik.** Tam ekran dokunma alanı, hedef seçimi (33/99/100/500/1000), tur sayısı; tur tamamlanınca ayrı titreşim. Sayaç günlük tutuluyor.
- **"Sıradaki vakit" Siri kısayolu.** Uygulamayı açmadan sıradaki vakti ve kalan süreyi söylüyor; Spotlight'ta da çıkıyor.
- **Kilit ekranı halka widget'ı** (`accessoryCircular`): vakte kalan süre halkası ve vaktin saati.
- Widget artık uygulamadaki **12/24 saat tercihini** kullanıyor.

### Bilinen sınır
- Kıble ve Siri kısayolu yalnızca gerçek cihazda anlamlı çalışır.
- Denetim Merkezi'ne "ezan sessiz" düğmesi eklenmedi: widget uzantısından planlanmış bildirimleri değiştirmek güvenilir değil, çalışmayan bir düğme yanlış güven verirdi.

## [0.8.0] - 2026-08-31

### Eklendi
- **Türetilmiş vakit hatırlatmaları.** Altı vaktin yanına beş yeni nokta: İşrak (kerahat bitişi), zeval ve akşam öncesi kerahat, şer'i gece yarısı ve gecenin son üçte biri (teheccüd). Hepsi mevcut vakitlerden cihazda hesaplanıyor — ek veri indirilmiyor. Hatırlatıcı eklerken "Türetilmiş Vakitler" bölümünden seçiliyor.
- **Dini günler.** Kandiller, Ramazan başlangıcı, bayramlar, Aşure, Arefe ve Regaib için akşam vaktinde bildirim; istersen bir gün önce öğle vaktinde de hatırlatır. Ayarlar > Bildirim ve ses'ten açılıyor.
- **Takvimi paylaş.** Vakit Takvimi sekmesindeki paylaş düğmesi aylık tabloyu görsel olarak paylaşıyor.

### Bilinen sınır
- Dini gün tarihleri **hicri takvimden hesaplanır**, ilan edilmiş tarihler değildir. Diyanet astronomik gözleme dayandığı için bir gün farklı olabilir; bildirim metni ve ayar açıklaması bunu belirtir.
- Bildirim kimliği türetilmiş noktayı da kapsadığı için bu sürüme geçerken bekleyen "yalnızca bu sefer atla" işaretleri sıfırlanır. Bildirimlerin kendisi korunur.

## [0.7.0] - 2026-08-31

### Eklendi
- **Sessiz pencereler.** Belirlediğin aralıklarda bildirimler sessiz gösterilir ya da hiç gösterilmez. Cuma namazı şablonu **açık geliyor** (öğleden 15 dk önce – 60 dk sonra); süresini değiştirebilir, modunu seçebilir ya da tamamen kapatabilirsin — istediğin vakit için kendi pencereni de ekleyebilirsin. Not: iPhone'da bir uygulama telefonu sessize alamaz — bu ayar yalnızca Ezan Vakti bildirimlerini etkiler, alarmlara dokunmaz.
- **Bildirim başına ses:** sistem sesi, uygulamanın kısa uyarı tonu ya da sessiz. Yeni bildirimlerin varsayılan sesi Ayarlar'dan seçiliyor.
- **Odak modunda göster.** Açıkken bildirimler Odak modunda özete düşmeden anında görünür. (Telefonun sessiz anahtarını delmez.)
- **Bildirimlere gün filtresi ve etiket.** Bir hatırlatma yalnızca seçtiğin günlerde çalabiliyor; etiket verirsen bildirim başlığında o yazıyor. Bildirim listesinde tek dokunuşla **Cuma namazı hatırlatıcısı** ekleniyor.
- **Vakit düzeltmeleri.** Her vakti −15…+15 dk kaydırabilirsin; bildirimler, alarmlar ve widget düzeltilmiş vakti kullanır.
- **Saat biçimi** (sistem / 24 saat / 12 saat) ve **konumu otomatik izle** anahtarı.

### Değişti
- Ayarlar ekranı bölümlendi: Genel · Bildirim ve ses · Sessiz pencereler · Görünüm · Bilgi.
- Vakit düzeltmesi değiştiğinde vakitler yeniden indirilmiyor; düzeltme cihazda uygulanıyor.

### Bilinen değişiklik
- Bildirimlerin kimliği gün bilgisini de kapsadığı için, bu sürüme geçerken bekleyen "yalnızca bu sefer atla" işaretleri sıfırlanır. Bildirimlerin kendisi korunur.

## [0.6.0] - 2026-08-31

### Düzeltildi
- **Tekrarlı alarmlar artık uygulama açılmadan da her gün kurulu.** 31 Ağustos'ta alarmların hiç çalmaması bu tasarım açığındandı: sisteme yalnızca tek sonraki çalış yazılıyor, ertesi gün uygulamanın açılmasına kalıyordu. Sabit saatli tekrarlı alarmlar sistemin kendi haftalık tekrarıyla kuruluyor; vakte çıpalı alarmların önümüzdeki 7 çalışı önden diziliyor.
- **Alarm çalmadan açılan bayat görev ekranı.** Dünden kalan görev oturumu artık 60 dakika sonra kendiliğinden kapanıyor; zincir güvenlik tavanına çarptığında da oturum kapatılıp alarmlar yeniden kuruluyor.
- **Ses seçicideki hayalet "Özel ses".** Yeni alarm, 0.5.1'de kaldırılan bir ses kimliğiyle başladığı için seçici "Özel ses" gösteriyordu; gerçekte sistem varsayılanı çalıyordu. Varsayılan düzeltildi, eski kayıtlar veritabanında temizleniyor.
- Kurulamayan alarm satırında artık "Kurulamadı" uyarısı görünüyor; sessiz kaybolmuyor.

### Eklendi
- **Alarm kopyalama:** satıra uzun basınca Kopyala/Sil menüsü; kopya "(kopya)" etiketiyle düzenleme ekranında açılıyor.
- **QR kod kütüphanesi:** okutulan kod adlandırılıp kaydedilebiliyor; yeni alarm kurarken "Kayıtlı kodlardan seç" ile yeniden kullanılıyor. Silmede kodu kullanan alarmlar uyarıyla listeleniyor.
- Ses satırının altında bilgilendirme: alarm, sistemin "Zil Sesi ve Uyarılar" seviyesiyle çalar (iOS üçüncü taraflara ses düzeyi denetimi vermiyor).

## [0.5.5] - 2026-08-30

### Düzeltildi
- **Always-On ekranda widget geri sayımı 15 dakikaya kadar bayatlayabiliyordu.** 0.5.4'teki ölçüm sistemin aralık sayacının Always-On'da çalıştığını gösterdi; geri sayım artık her iki modda da sistem tarafından çiziliyor, dakikalık kare üretimi kaldırıldı. Vakit geçince sayaç 0:00'da duruyor (eskiden yukarı saymaya başlıyordu).

## [0.5.4] - 2026-08-30

### Eklendi
- **Alarm durunca karar ekranı.** Alarmı durdurunca uygulama açılıyor ve büyük iki düğme çıkıyor: görevli alarmda "Görevi yap / Ertele", görevsizde "Tamam / Ertele". Erteleme süresi düğmenin üstünde, kalan hak altında.

### Düzeltildi
- **Görevsiz alarmlarda "Erteleme sayısı" ayarı hiçbir şey yapmıyordu** — sistem uyarısındaki Ertele düğmesi sayılamıyordu, sınırsız ertelenebiliyordu. Erteleme artık uygulama içinde sayılıyor; sistem düğmesi kaldırıldı.
- Görevsiz alarm çalıp kapatıldıktan sonra ertesi günkü alarm, uygulama açılana kadar kurulmuyordu; "Tamam" artık ertesi günü kuruyor.

### Değişti
- Görevli alarmda ara ekranda seçim süresi 30 sn (dolarsa alarm döner). Görevsizde ekran 45 sn sonra kendini kapatıyor.
- Erteleme kapalı görevsiz alarmlar eskisi gibi: durdurunca uygulama açılmaz.

## [0.5.3] - 2026-08-30

### Düzeltildi
- **Bir alarmın görevi tamamlanınca aynı güne kurulu diğer alarmlar siliniyordu.** Güneş alarmının QR görevi bitince 08:45 alarmı hiç çalmıyordu. Artık yalnızca biten alarmın zinciri temizleniyor ve görev bitince alarmlar yeniden kuruluyor.

### Değişti
- QR görevinin süresi 120 saniyeden 90 saniyeye indi.
- Always-On ekranda geri sayım deneme amaçlı sistemin aralık sayacıyla çiziliyor (bayatlama sorunu için ölçüm).

## [0.5.2] - 2026-08-30

### Düzeltildi
- **Widget'a dokununca uygulama üzerine ikinci bir ana sayfa açılıyordu** ("sağdan ekran geliyormuş gibi"). Widget'ın gönderdiği adres, Flutter'ın derin bağlantı işlemiyle ana sayfanın üstüne bir kopya olarak push ediliyordu; adres kaldırıldı, dokunuş uygulamayı doğrudan açıyor.
- **Always-On ekranda geri sayım canlı sayacın bir dakika önünde kalıyordu** (açıkken 4:25:33, kilitleyince 4:26). Kareler artık tam dakikaya hizalı ve her kare geçerli olduğu dakikayı gösteriyor.

### Değişti
- Widget yazı boyutları yeniden ayarlandı: tarih satırları büyüdü, vakit saati ve geri sayım küçülüp inceldi.
- Orta boy widget'ta vakit listesindeki ad–saat arası boşluk daraltıldı.
- Hizalama ayarı (sol/orta/sağ) kilit ekranı widget'ında da geçerli.

## [0.5.1] - 2026-08-29

### Eklendi
- Widget'lara **tarih**: gün adı, miladi tarih ve hicri tarih. Hicri tarih uygulamanın hesabıyla birebir aynı.
- Widget'a **hizalama ayarı**: sola yaslı, ortalı veya sağa yaslı. Widget'a uzun basıp "Widget'ı Düzenle" ile seçiliyor.
- Sıradaki vakit ertesi güne aitse widget artık **"YARIN"** yazıyor.

### Düzeltildi
- **Orta boy widget iki farklı günü gösteriyordu:** Yatsı'dan sonra soldaki vakit yarına, sağdaki liste bugüne aitti ve listede hiçbir satır vurgulanmıyordu.
- **Kilit ekranı kapalıyken (Always-On) geri sayım** "5 hours 51 minutes" gibi okunmaz bir biçime düşüyordu; artık `5:34:--` yazıyor.
- Açık temada widget zemini düz beyaz kart gibi görünüyordu.
- Widget'a dokununca açılan adres uygulamada tanımlı değildi.
- **Alarm ses seçicisindeki üç seçenek aynı sesi çalıyordu.** Projede ses dosyası olmadığı için "Ezan" ve "Alarm sesi" de sistem varsayılanına düşüyordu; çalışmayan iki seçenek kaldırıldı, varsayılan sistem alarm sesi oldu.

### Değişti
- Widget'lar dikeyde yeniden düzenlendi: tarih ve konum üstte küçük, vakit ve geri sayım altta baskın. Alt boşluklar kapandı.
- Kilit ekranı widget'ından "SIRADAKİ" etiketi kalktı, geri sayım büyüdü.
- Saatin üstündeki tek satırlık (inline) kilit ekranı widget'ı kaldırıldı.

## [0.5.0] - 2026-08-26

### Eklendi
- **iOS ana ekran widget'ı** (küçük ve orta boy): sıradaki vakit, saati ve geri sayım. Orta boyda ayrıca günün altı vaktinin şeridi — geçenler soluk, sıradaki vurgulu.
- **iOS kilit ekranı widget'ı** (dikdörtgen ve satır içi).
- Widget uygulamanın gün dilimi paletini kullanıyor: vakit geçtikçe zemin sabahtan geceye kayıyor.
- Widget uygulama açılmadan da doğru kalıyor — bir haftalık vakit verisi paylaşılıyor ve sıradaki vakti widget kendisi hesaplıyor.

### Değişti
- **iOS minimum sürümü 13.0'dan 17.0'a yükseldi.** Kilit ekranı widget'ları için gerekli; iOS 13–16 çalıştıran cihazlar bu sürümden itibaren güncelleme alamayacak.
- Hatırlatıcı satırlarındaki ayrı "Bu seferi atla" eylemi kalktı; tek seferlik atlama artık kapatma anahtarının uzantısı. Anahtarı kapatınca çıkan çubuktan "Yalnızca bu sefer" seçilebiliyor, atlanan satır kapalı görünüyor ve alt metni hangisi olduğunu yazıyor.

### Düzeltildi
- **Görev ekranları uykulu gözle okunacak hâle getirildi.** Uygulama tamamen kapalıyken alarm durdurulduğunda görev ekranı hiç açılmıyor, ertelenmiş görevli alarm da satırdan kapatılabiliyordu — soğuk açılışta bekleyen görev oturumu okunmuyordu.
- Eylemli bildirim çubukları ekranda kalıcı oluyor ve iki satıra taşıyordu; artık süresi dolunca kendiliğinden kapanıyor ve tek satırda duruyor.

## [0.4.1] - 2026-08-25

### Düzeltildi
- Alarm oluştururken QR kod okutulduktan sonra ekran donuyordu: kod alana yazılıyor ama **"Kaydet" ve geri düğmesi cevap vermiyordu**. Kamera, kod görüş alanında kaldığı sürece aynı kodu her karede yeniden okuyor ve her okuma bir sayfa kapatıyordu; okuyucunun altındaki alarm ekranı da böylece yığından düşüyordu. Artık ilk kod kabul ediliyor, sonrakiler yok sayılıyor.
- Aynı sorun **QR göreviyle alarm kapatmada** da vardı; görev tamamlandıktan sonra ekranın altındaki sayfa kapanıyordu.

## [0.4.0] - 2026-08-21

### Eklendi
- **Görevle kapatma:** alarm artık kaydırıp geçilemiyor; susturmak için seçtiğin görevi yapman gerekiyor. Üç görev var — **Matematik** (soruları çöz), **Sallama** (telefonu hedeflenen sayıda salla), **QR okutma** (yatağından uzağa yapıştırdığın kodu okut). Görev yapılmazsa alarm geri döner. *Şimdilik yalnızca iOS'ta.*
- QR görevinin kodu alarm oluşturulurken **okutularak ya da elle yazılarak** kaydedilir. Kod girilmeden görevli alarm kaydedilemez.
- **Erteleme sayısı sınırı:** her alarm için kaç kez ertelenebileceği seçilebiliyor. Görevli alarmlarda "Sınırsız" listelenmez — görev hiç yapılmadan sonsuza kadar ertelenebilirdi.
- **Kademeli acil çıkış:** görevi yapamadığın durumlar için çıkış hep duruyor, ama her kullanımda zorlaşıyor: basılı tutma → cümle yazma → cümle + geri sayım. Bir hafta kullanılmazsa kademe geriler.
- Ertelenen alarmın ne zaman çalacağı **alarm satırında ve ana ekrandaki SIRADAKİ kartında** görünüyor. Ertelenmiş görevli alarm, görev yapılmadan kapatılamıyor.
- Bildirim satırına da **tek seferlik atlama** eylemi eklendi; daha önce yalnızca alarmlarda vardı.

### Değiştirildi
- **Silme onayı kalktı.** Alarm, bildirim ve konum listelerinde satırı sola kaydırmak doğrudan siliyor; altta "Geri al" çıkıyor. İki adımlık onay, tek adımlık geri almadan daha zahmetliydi.
- Alarm ekranındaki seçim satırları (ses, erteleme, görev) uygulamanın satır diline geçti; değerler sağa yaslı, erteleme ayarları "Ertele"ye bağlı olduğu belli.
- Alt gezinme çubuğunda seçili sekme, ikonu **ve** etiketiyle birlikte vurgulanıyor; öğeler kenarlara daha dengeli dağıldı.
- Çalar ekran uygulamanın tasarım diline taşındı; iOS'a Türkçe yerelleştirme eklendi.
- Matematik görev ekranı yeniden düzenlendi: soru tek odak noktası, ilerleme noktalarla gösteriliyor.

### Düzeltildi
- Silme geri bildirimi tüm bildirim ve alarmların yeniden planlanmasını bekliyordu; "Geri al" satır kaybolduktan saniyeler sonra beliriyordu.
- Görev zincirinin güvenlik tavanı her planlamada sıfırlanıyordu; durmuş bir zincir yeniden canlanıp alarmın sürekli çalmasına yol açabiliyordu.
- Görev ekranı üst üste açılabiliyor, her açılış geri sayımı baştan başlatıyordu.
- Görev süresi dolmadan nöbetçi alarmı erken çaldırıyordu.
- Görev gövdeleri dar ekranda taşıyordu.

## [0.3.3] - 2026-08-04

### Düzeltildi
- İl merkezlerinde konum adı "Ankara, Ankara" gibi iki kez yazılıyordu; tekrar eden ad artık tek kez gösteriliyor. Kayıtlı konumlar da kendiliğinden düzelir.

## [0.3.2] - 2026-08-04

### Değiştirildi
- Varsayılan tema modu **Sistem** oldu; uygulama ilk açılışta cihazın açık/koyu tercihini izliyor. Ayarlar → Görünüm'den her zaman değiştirilebilir.
- Açık temada kayan segmentteki seçili hapın altındaki gri gölge kaldırıldı.

### Düzeltildi
- Açık temada **dakika seçme tekerleğinde** seçili dakika görünmüyordu; seçim bandı satırın üzerini opak beyazla örtüyordu. Hem bildirim ekleme hem alarm ekranında düzeltildi.

## [0.3.1] - 2026-08-04

### Düzeltildi
- Vakitler sekmesindeki **ayarlar (dişli) ikonu** ekranın sağ kenarına yaslanmıyor, diğer içeriğin hizasından yaklaşık iki kat içeride duruyordu.

## [0.3.0] - 2026-08-04

### Eklendi
- **Vakte göre renk:** arayüz paleti gün içinde namaz vakitleriyle birlikte ilerler — ÇİVİT (İmsak–Öğle), KURŞUNİ (Öğle–İkindi), ERGUVAN (İkindi–Yatsı), SÜMBÜL (Yatsı–İmsak). Her paletin açık temada bir karşılığı var: NİLÜFER, SEDEF, GÜLKURUSU, LEYLAK.
- **Açık tema** ve **Sistem** tema modu. Ayarlar → Görünüm'den seçilir.
- "Vakte göre renk" kapatıldığında dört paletten biri **sabit** olarak seçilebilir.
- Ana ekrandaki **SIRADAKİ** kartından bildirimi veya alarmı **yalnızca o seferliğine** kapatma. Kalıcı kapatma Bildirimler ve Alarmlar ekranlarında kalır; karttaki anahtar kapalıyken satır "Yalnızca bu sefer atlanacak" yazar ve örnek geçince kendiliğinden normale döner.
- Yeni **ERGUVAN uygulama ikonu** ve uyumlu açılış ekranı. İkon yalnızca launcher ve açılış ekranında görünür; uygulama içi başlıklardan kaldırıldı.

### Değiştirildi
- **Gezinme yeniden düzenlendi:** alt çubukta **Vakitler · Takvim · Hatırlatıcılar** olmak üzere üç sekme var. Hamburger menü kaldırıldı; Ayarlar'a Vakitler sekmesinin sağ üstündeki dişli ikonundan gidiliyor. Geri tuşu ikinci veya üçüncü sekmedeyken Vakitler'e döner.
- **Bildirimler ve Alarmlar tek "Hatırlatıcılar" ekranında birleşti**; aralarında üstteki segment ile geçiliyor. Sağ üstteki "+" seçili bölümün tipini ekler.
- Uygulama tipografisi **Manrope**'a geçti; sayaç ve saat kolonları sabit genişlikli rakam kullanıyor, rakamlar değişirken satır oynamıyor.
- Tüm ekranlar tek bir yüzey düzenine taşındı: kart içinde kart yok, gruplar ayıraçla bölünüyor.
- Sekme ve seçim şeritleri **kayan hap** animasyonuna geçti.
- Alarm, bildirim ve konum listelerinde "ekle" düğmesi üst çubuğa taşındı; kayan düğme artık son satırın üzerini kapatmıyor.
- Konum adları her yerde aynı sırada gösteriliyor: "Kadıköy, İstanbul".
- Palet değişimleri 400 ms yumuşak geçişle uygulanıyor.

### Düzeltildi
- Bildirim veya alarm eklendikten, silindikten ya da kapatıldıktan sonra ana ekrandaki **SIRADAKİ** kartı eski listeyi göstermeye devam ediyordu. Listeler artık tek yerde tutuluyor.
- Aktif konum satırı yeniden düzenlenebiliyor; AKTİF rozeti düzenleme ikonunun yerini almıyor.
- Uzun konum ve alarm etiketleri satırdan taşmak yerine kırpılıyor.
- GPS ile konum değişimi artık manuel değişimle aynı kanonik yolu izliyor; hesaplama önbelleği ve eski konumun bildirimleri doğru temizleniyor.
- Alarm planlaması başarısız olduğunda hata sessizce yutulmuyor, loglanıyor.

## [0.2.1] - 2026-06-11

### Değiştirildi
- Alarmlar artık ana ekranda ayrı bir **alt sekmede** (önceki menü girişi kaldırıldı); namaz vakitleri ile alarmlar arasında tek dokunuşla geçiş.
- Alarm ekleme ekranı yenilendi:
  - Tekrar günleri tek satırda; **"Her gün"** ve **"Hafta içi"** hızlı seçimleri gün seçimiyle çift yönlü senkron çalışır.
  - "Vakte göre" alarmlarda dakika seçimi artık (bildirimlerdeki gibi) **vakit-başına sınırlı tekerlek** ile yapılıyor; Önce / Tam vaktinde / Sonra.
- Alarm ekranları uygulamanın geneliyle görsel olarak hizalandı (gece gradyanı, altın vurgular).

## [0.2.0] - 2026-06-09

### Eklendi
- **Sesli alarm** özelliği: kapatılana kadar çalan, sessiz modu delen, ertelenebilir alarmlar (bildirimlerden ayrı).
  - İki tür: **sabit saat** ve **vakte göre** (bir namaz vaktinden önce/sonra dakika sapmasıyla).
  - Haftanın günlerine göre tekrar, etiket, titreşim ve erteleme (snooze) ayarları.
  - **Ses seçimi:** gömülü sesler (ezan/alarm) ya da cihazınızdan kendi ses dosyanız.
  - **Android:** kilit ekranında açılan tam ekran çalar ekran; cihaz yeniden başladığında alarmlar yeniden kurulur.
  - **iOS:** AlarmKit ile sistem alarmı; erteleme desteği. (Yalnızca **iOS 26 ve üzeri**; daha eski sürümlerde alarm kaydedilir ancak çalmaz.)

> Not: iOS'ta özel ses olarak yalnızca desteklenen biçimler (caf/aiff/wav, ≤30 sn) çalar; diğer biçimler varsayılan alarm sesine düşer.

## [0.1.15] - 2026-06-09

### Eklendi
- Android dağıtım altyapısı: Play internal testing'e otomatik yükleme (GitHub Actions + fastlane), mağaza varlıkları ve Data Safety dokümanları.
- Tek tag ile iOS + Android yayını; gerektiğinde tek platforma sürüm (`--ios` / `--android`).

### Değiştirildi
- Android bildirim durum çubuğu ikonu monokrom hale getirildi (beyaz kare görünümü giderildi).

> Not: Bu sürümde iOS tarafında kullanıcıya yönelik davranış değişikliği yoktur; değişiklikler Android dağıtım altyapısı ve ortak araçlarla ilgilidir.

## [0.1.14] - 2026-06-07

### Değiştirildi
- İşlem bildirimleri (snackbar) artık birbirini beklemiyor: yeni bir işlem yapıldığında önceki mesaj anında kaldırılıp yeni mesaj hemen gösterilir.

## [0.1.13] - 2026-06-07

### Düzeltildi
- Tüm bildirimler silindiğinde, daha önce zamanlanmış OS bildirimlerinin (örn. "Yatsı 15 dk önce") iptal edilmeyip tetiklenmeye devam etmesi giderildi. Bildirim planlayıcı, ayar listesi boş olsa da önce tüm zamanlanmış bildirimleri iptal eder. Ek olarak, vakit verisi yokken yapılan silme/değişikliklerde de eski bildirimler iptal edilir.

## [0.1.12] - 2026-06-07

### Değiştirildi
- Ana ekran başlığında ikon ile uygulama adı arasına boşluk eklendi.

## [0.1.11] - 2026-06-07

### Değiştirildi
- Ana ekran başlığındaki uygulama ikonu biraz küçültüldü (58 → 44 px).

## [0.1.10] - 2026-06-07

### Düzeltildi
- Otomatik TestFlight dağıtım hattı (GitHub Actions) çalışır hale getirildi: fastlane `multi_json` bağımlılığı eklendi, sürüm script'i yalnızca `main` dalında çalışacak şekilde sınırlandı ve dağıtım imzalaması Apple Distribution sertifikasıyla yapılandırıldı. Workflow elle de tetiklenebilir (`workflow_dispatch`).

## [0.1.9] - 2026-06-07

### Düzeltildi
- Ana ekran başlığındaki uygulama ikonu yuvarlatıldı; full-bleed ikon köşeli/kare görünüyordu.

### Eklendi
- GitHub Actions ile tag tabanlı otomatik TestFlight dağıtımı (`scripts/release_tag.sh` ile tag at → bulutta derle ve yükle; fastlane).

## [0.1.8] - 2026-06-06

Görsel iyileştirmeler.

### Değiştirildi
- Uygulama ikonu yeniden düzenlendi: artık tam-taşan (full-bleed) lacivert zemin + altın motif. iOS'taki şeffaf köşelerden kaynaklanan "kutu içinde kutu"/siyah köşe görünümü giderildi.

### Eklendi
- Açılış ekranı (splash): lacivert zemin üzerinde altın motif (`flutter_native_splash`). Önceki varsayılan placeholder ve buna bağlı "default launch image" uyarısı giderildi.

## [0.1.7] - 2026-06-06

iOS yükleme uyarısı düzeltmesi.

### Düzeltildi
- `Info.plist`'e `NSLocationAlwaysAndWhenInUseUsageDescription` açıklama metni eklendi. Konum kütüphaneleri "Always" konum API'sine referans verdiğinden App Store Connect yüklemesinde "Missing purpose string" (90683) uyarısı çıkıyordu; uygulama bu izni kullanmasa da Apple açıklama metnini bekliyor.

## [0.1.6] - 2026-06-06

iOS derleme düzeltmesi.

### Düzeltildi
- iOS derlemesi CocoaPods'a sabitlendi: `flutter_local_notifications` Swift Package Manager'ı (SPM) desteklemediğinden SPM açıkken Xcode paket çözümlemesi başarısız oluyordu (`Xcode failed to resolve Swift Package Manager dependencies`). Release scripti artık derlemeden önce SPM'i kapatır; tüm eklentiler CocoaPods üzerinden gelir.

## [0.1.5] - 2026-06-06

Mağaza çıkışı hazırlığı (iOS TestFlight).

### Değiştirildi
- Uygulama adı "Ezan Vakti - Hatırlatıcı"dan **"Ezan Vakti & Alarm"a** güncellendi.
- Android uygulama kimliği gerçek pakete taşındı (`com.example.ezanvakti` → `com.ekrembulbul.ezanvakti`); iOS bundle kimliğiyle tutarlı hâle getirildi.

### Eklendi
- Gizlilik politikası taslağı (konum ve üçüncü taraf servis kullanımını açıklar).
- Android release imzalama altyapısı (`key.properties` deseni; anahtar repoya konmaz).
- iOS export compliance beyanı (yalnızca standart HTTPS; `ITSAppUsesNonExemptEncryption=false`).
- iOS TestFlight yükleme otomasyon scripti (`scripts/release_ios.sh`): sürüm/build yönetimi, IPA derleme ve yükleme tek komutta.

## [0.1.4] - 2026-06-06

İç iyileştirme.

### Değiştirildi
- Konum değişim mantığı tek kanonik yola indirildi: aktif konum ayarlama, hesaplama parametresi değişiminde önbellek geçersizleştirme ve bildirim iptali artık `LocationService.changeLocation` üzerinden yürür; vakit yükleme tek pencerede kalır. Konum değişiminde oluşabilecek gereksiz çift veri çekimi ve nadir bir bildirim-iptali sıralama sorunu giderildi.

## [0.1.3] - 2026-06-06

Performans iyileştirmesi.

### Değiştirildi
- Arka planda tutulan vakit penceresi daraltıldı: bugünden önce 7 yerine 2 gün, sonra 21 yerine 10 gün (toplam 28 → 13 gün). Gereksiz API isteği azaltıldı; 7 günlük bildirim planlama penceresi tamponuyla korundu.

## [0.1.2] - 2026-06-05

Kararlılık düzeltmeleri.

### Düzeltildi
- Aladhan API hız sınırı (429) yönetimi: geçici hatalarda (429/5xx/zaman aşımı) sınırlı yeniden deneme ve bekleme (backoff) uygulanır, `Retry-After` başlığına uyulur. Hız sınırı aşıldığında aylık uçtan günlük uca düşüp istek sayısını katlama davranışı kaldırıldı; kalıcı sınırda önbelleğe düşülür.
- Kullanıcı tüm bildirimleri silse bile konum değiştirince varsayılanların geri gelmesi giderildi; varsayılan bildirimler artık yalnızca ilk açılışta bir kez oluşturulur.

### Değiştirildi
- Flutter sürümü yükseltildi; iOS 26 / Xcode 26.5 ile debug modunda yaşanan başlatma çökmesi (EXC_BAD_ACCESS) giderildi ve iOS UIScene yaşam döngüsüne geçildi.

## [0.1.1] - 2026-06-05

Bildirim güvenilirliği düzeltmeleri.

### Eklendi
- Uygulama ön plana geldiğinde bildirimler otomatik yeniden planlanır; kullanıcı uzun süre açmasa bile kapsama güncel kalır.
- Android 12+ exact alarm izni kapalıyken uyarı ve sistem ayarlarına yönlendirme.

### Düzeltildi
- Bildirim planlaması 7 günlük pencereye sınırlandı ve iOS'un 64 bildirim sınırına göre kapatıldı (aşırı planlama ve sessizce düşen bildirimler giderildi).
- Bildirim kimlikleri çakışmaya dayanıklı sayısal değere geçti.
- Bekleyen bildirim bilgisi artık kimlikten doğru çözülüyor.
- Bildirim izni alınamadığında daha güvenli (false) varsayım.

### Değiştirildi
- Bildirim ayarı ekleme/silme depolama arayüzüne taşındı (iç refaktör).

## [0.1.0] - 2026-06-04

İlk sürüm. Türkiye odaklı, global desteğe de açık bir namaz vakti ve hatırlatma uygulaması (Android + iOS). Vakitler **Aladhan API** ile koordinat tabanlı hesaplanır, cihazda saklanır ve internet olmadan da görüntülenir; kişisel veri hiçbir sunucuya gönderilmez.

**Konum**
- Online adres araması (Photon / OpenStreetMap, anahtarsız, global) veya GPS ile otomatik konum.
- Birden çok kayıtlı konum; ekleme, düzenleme ve hızlı geçiş.
- İlk konum eklenince ülkeye göre bölgesel varsayılan hesaplama yöntemi.

**Hesaplama**
- Uygulama geneli varsayılan + konuma özel override: yöntem (Diyanet vb.), İkindi mezhebi (Şafi/Hanefi) ve yüksek enlem düzeltmesi.
- Türkiye varsayılanı Diyanet; İkindi asr-ı evvel (standart/Şafi) ile hesaplanır.

**Vakitler ve bildirimler**
- Günün vakitleri, sonraki vakte geri sayım ve 30 günlük takvim.
- Vakit bazlı bildirimler: tam vaktinde ve/veya X dakika önce, izin yönetimiyle.
- Hicri tarih gösterimi ve offline çalışma (vakitler cihazda SQLite ile saklanır).

**Arayüz**
- Her ekran boyutuna uyan, kaydırmasız ana ekran; karanlık tema.
- Takvim, bildirim ve ayarları toplayan modern menü.

[0.1.15]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.15
[0.1.14]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.14
[0.1.13]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.13
[0.1.12]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.12
[0.1.11]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.11
[0.1.10]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.10
[0.1.9]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.9
[0.1.8]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.8
[0.1.7]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.7
[0.1.6]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.6
[0.1.5]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.5
[0.1.4]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.4
[0.1.3]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.3
[0.1.2]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.2
[0.1.1]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.1
[0.1.0]: https://github.com/ekrembulbul/ezanvakti/releases/tag/v0.1.0
