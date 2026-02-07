# Mini Task & Habit Tracker

Bu proje, Flutter kullanılarak geliştirilmiş; temiz mimari (Clean Architecture) prensiplerine sadık, modern ve ölçeklenebilir bir Görev ve Alışkanlık Takip uygulamasıdır.

## Projenin Çalıştırılması

Projeyi lokalinizde çalıştırmak için aşağıdaki adımları izleyebilirsiniz:

1.  **Repoyu klonlayın:**
    ```bash
    git clone https://github.com/EmreDzc/mini_task_tracker.git
    cd mini_task_tracker
    ```

2.  **Bağımlılıkları yükleyin:**
    ```bash
    flutter pub get
    ```

3.  **Code Generation (Hive ve Riverpod için):**
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

4.  **Uygulamayı başlatın:**
    ```bash
    flutter run
    ```

## 🏗 Mimari Yaklaşım

Projede **Clean Architecture** prensipleri benimsenmiş ve **Feature-First** yerine **Layer-First** klasör yapısı kullanılmıştır.

* **Domain Layer:** Uygulamanın iş kurallarını içeren soyut katman. `Repository Interface`'leri (Sözleşmeler) burada bulunur. UI ve Data katmanları arasındaki bağımlılığı tersine çevirmek (Dependency Inversion) için kullanılmıştır.
* **Data Layer:** Veri kaynakları (`Hive Local`, `Fake Remote API`) ve `Model` sınıfları burada bulunur. Repository pattern ile verinin kaynağı soyutlanmıştır.
* **Presentation Layer:** `Riverpod` ile state yönetimi yapılır. UI kodları (Screen, Widget) ve Logic (Notifier) buradadır.

**Not:** Proje ölçeği ("Mini App") göz önünde bulundurularak, *Over-engineering*'den kaçınmak amacıyla Data Modelleri doğrudan UI katmanında kullanılmış, ekstra bir Entity-Mapper dönüşümüne ihtiyaç duyulmamıştır.

## State Management: Riverpod

Projede State Management çözümü olarak **Riverpod** (Generator syntax ile) tercih edilmiştir.

**Seçim Gerekçesi:**
* **Compile-safe:** Hataları çalışma zamanında değil derleme zamanında yakalaması.
* **Test Edilebilirlik:** `ProviderContainer` sayesinde UI'dan bağımsız mantık testleri yazılabilmesi.
* **Separation of Concerns:** UI ve İş Mantığını kesin çizgilerle ayırması.
* **AsyncValue:** Asenkron işlemleri (Loading, Error, Data) yönetmek için yerleşik ve güçlü bir yapı sunması.

## Özellikler ve Bonuslar

* ✅ **Görev Yönetimi:** Ekleme, Silme (Swipe-to-delete), Tamamlama, Filtreleme (All/Active/Done) ve Arama.
* ✅ **Alışkanlık Takibi:** Zinciri kırma (Streak) mantığı, Günlük hedef takibi.
* ✅ **Fake API Simülasyonu:** `Future.delayed` ile internet gecikmesi ve hata senaryoları simüle edilmiştir.
* ✅ **Local Storage:** Hive ile veriler kalıcı olarak saklanır.
* 🌑 **Dark Mode Desteği (Bonus):** Uygulama içerisinde dinamik tema değiştirme özelliği.
* 🇬🇧 **Localization (Bonus):** Uygulama dili tamamen İngilizce olarak tasarlanmıştır.
* 💡 **Smart Empty States (Bonus):** Listeler boşken kullanıcıyı motive eden rastgele sözler gösterilir.

## 🛠 Bilinen Eksikler ve Geliştirme Önerileri

* **Backend Entegrasyonu:** Şu an Fake API kullanılmaktadır, gerçek bir REST API veya Firebase entegrasyonu yapılabilir.
* **Bildirimler:** Görev saatleri veya alışkanlık hatırlatmaları için `flutter_local_notifications` eklenebilir.
* **İstatistikler:** Alışkanlıklar için grafiksel (Chart) raporlama ekranı eklenebilir.

---
Geliştirici: Emre Duzcu