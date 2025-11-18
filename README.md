# Aurora Flow – iOS Konsept Uygulaması

Aurora Flow, modern cam efekti ve neon geçişleriyle öne çıkan, günlük ritmini düzenlemek isteyen kullanıcılar için hazırlanmış konsept bir iOS uygulamasıdır. Uygulama SwiftUI ile tasarlanmış olup, dashboard, planlama, içgörü ve profil sekmelerinden oluşan yüksek etkileşimli bir deneyim sunar.

## Özellikler
- **Dashboard** – Cam efektli kartlarla günlük fokus süreleri, seri günler, önerilen seanslar ve dinamik duygu halkasını gösterir.
- **Plan** – Gün içerisindeki nefes, fokus, uyku ve hareket seanslarını saat bazında listeler.
- **Insight** – Duygu spektrumu, fokus süresi ve uyku ritmi gibi mini analitik kartları içerir.
- **Profil** – Kullanıcının rozetlerini, lokasyonunu ve avatarını minimalist bir tasarımla sunar.

## Dosya Yapısı
```
AuroraFlowApp/
├── AuroraFlowAppApp.swift          # Uygulama girişi ve ortam nesnesi
├── Extensions/
│   └── Color+Hex.swift             # Hex string'den Color üretimi
├── Models/
│   ├── MoodLog.swift               # Duygu günlüğü modeli
│   ├── UserProfile.swift           # Profil modeli
│   └── WellnessSession.swift       # Seans modeli
├── Services/
│   └── MockDataService.swift       # Tasarım için sahte veri servisi
├── ViewModels/
│   └── DashboardViewModel.swift    # Dashboard verilerini yöneten katman
└── Views/
    ├── Components/
    │   ├── GlassmorphismCard.swift # Cam efekti kapsayıcı
    │   ├── GradientButton.swift    # Gradient buton bileşeni
    │   └── MoodRingView.swift      # Duygu halkası görselleştirmesi
    ├── ContentView.swift           # Sekmeli ana görünüm
    ├── DashboardView.swift         # Ana akış ekranı
    ├── InsightsView.swift          # İçgörü sekmesi
    ├── ProfileView.swift           # Profil sekmesi
    └── ScheduleView.swift          # Günlük plan sekmesi
```

## Çalıştırma ve Test Etme (macOS)
1. **Projeyi açın**  
   - Xcode 15 veya üzeri sürümü açın ve `File > Open...` menüsünden bu depodaki `AuroraFlowApp` klasörünü seçin.  
   - Eğer ayrı bir SwiftUI projesine dahil etmek isterseniz `AuroraFlowApp` içeriğini yeni bir SwiftUI App hedefine ekleyebilirsiniz.
2. **Simülatörde çalıştırın**  
   - Xcode sol üstten hedef olarak iPhone 15 Pro gibi bir iOS simülatörü seçin.  
   - `Cmd + R` (Run) kısayolu ile uygulamayı build edip simülatörde açın. Bu adım tüm sekmeleri (Dashboard, Plan, Insight, Profil) gerçek zamanlı görmenizi sağlar.
3. **Canvas önizlemelerini kullanın**  
   - Her SwiftUI dosyasının sağ üstünde yer alan `Resume` butonuna tıklayarak Canvas önizlemesini aktifleştirin.  
   - Kartların cam efektlerini, Mood Ring animasyonunu ve plan kartlarını tek tek test etmek için ilgili View dosyalarını seçebilirsiniz.
4. **Gerçek cihazda çalıştırma (opsiyonel)**  
   - Apple geliştirici hesabınızla giriş yaptıysanız kendi iPhone'unuzu USB ile bağlayıp hedef cihaz olarak seçebilir, aynı `Cmd + R` kısayolu ile gerçek cihazda deneyebilirsiniz.

> Not: Proje herhangi bir üçüncü parti bağımlılık içermediğinden ekstra pod/Swift Package kurulumu yapmanıza gerek yoktur.
