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

## Çalıştırma
SwiftUI projesini Xcode'da açmak için `AuroraFlowApp` klasörünü yeni bir SwiftUI App projesine ekleyebilir veya mevcut bir projeye dahil edebilirsiniz. Dosyalar önizlemelerle birlikte geldiğinden, Xcode Canvas üzerinden bileşenleri hızla deneyebilirsiniz.
