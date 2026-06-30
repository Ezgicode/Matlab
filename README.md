# MATLAB Optimization UI

Bu proje, MATLAB uzerinde gelistirilmis grafik arayuzlu bir optimizasyon uygulamasidir. Arayuz uzerinden farkli benchmark fonksiyonlari secilebilir, optimizasyon algoritmasi ve parametreleri ayarlanabilir, ardindan fonksiyon yuzeyi ile yakinsama grafigi birlikte incelenebilir.

## Ozellikler

- Goldstein-Price, Michalewicz, Schwefel ve Bohachevsky test fonksiyonlari
- Gradient Descent, Momentumlu Gradient Descent, RMSProp ve ADAM algoritmalari
- Ogrenme orani, iterasyon sayisi ve algoritmaya ozel beta/gamma/epsilon parametreleri
- 3B surface plot gosterimi
- Iterasyonlara gore yakinsama grafigi
- Bulunan optimum nokta, fonksiyon degeri, gercek optimum ve hata bilgisi

## Proje Dosyalari

| Dosya | Aciklama |
| --- | --- |
| `OptimizationUI.m` | Ana grafik arayuz dosyasi |
| `gradientDescent.m` | Gradient Descent algoritmasi |
| `gdWithMomentum.m` | Momentumlu Gradient Descent algoritmasi |
| `rmsProp.m` | RMSProp algoritmasi |
| `adam.m` | ADAM algoritmasi |
| `numericalGradient.m` | Sayisal gradyan hesaplama yardimci fonksiyonu |
| `goldsteinPrice.m` | Goldstein-Price test fonksiyonu |
| `michalewiczFunction.m` | Michalewicz test fonksiyonu |
| `schwefelFunction.m` | Schwefel test fonksiyonu |
| `bohachevskyFunction.m` | Bohachevsky test fonksiyonu |
| `captureScreenshots.m` | Arayuzu acip screenshot kaydetmek icin yardimci script |
| `OPTIMIZATION FALL 2025 RAPOR.pdf` | Proje raporu |

## Gereksinimler

- MATLAB
- Grafik arayuz ve 3B cizim fonksiyonlarini destekleyen standart MATLAB kurulumu

Ek toolbox gereksinimi yoktur; proje temel MATLAB fonksiyonlari ile calisir.

## Kurulum ve Calistirma

1. Bu klasoru MATLAB'da acin.
2. MATLAB Current Folder konumunun proje klasoru oldugundan emin olun.
3. Komut penceresinde asagidaki komutu calistirin:

```matlab
OptimizationUI
```

Alternatif olarak dosyayi MATLAB Editor'de acip **Run** butonuna basabilirsiniz.

## Kullanim

1. Sol panelden test fonksiyonunu secin.
2. Kullanmak istediginiz optimizasyon algoritmasini secin.
3. Alpha, maksimum iterasyon ve algoritmaya gore gorunen ek parametreleri duzenleyin.
4. **HESAPLA (Find)** butonuna basin.
5. Orta panelden fonksiyon yuzeyini, sag panelden yakinsama grafigini ve sonuc bilgilerini inceleyin.

## Ekran Goruntuleri

Asagidaki ekran goruntuleri proje raporundaki calisan uygulama ciktilarindan alinmistir.

### Schwefel - Gradient Descent

![Schwefel Gradient Descent](screenshots/schwefel-gradient-descent.png)

### Bohachevsky - RMSProp

![Bohachevsky RMSProp](screenshots/bohachevsky-rmsprop.png)

### Michalewicz - Gradient Descent

![Michalewicz Gradient Descent](screenshots/michalewicz-gradient-descent.png)

### Goldstein-Price - Gradient Descent

![Goldstein-Price Gradient Descent](screenshots/goldstein-price-gradient-descent.png)

## Yeni Screenshot Alma

MATLAB kurulu bir ortamda ana arayuzun guncel ekran goruntusunu almak icin:

```matlab
captureScreenshots
```

Bu komut `screenshots/matlab-ui-current.png` dosyasini olusturur.

## Notlar

- Algoritmalar sayisal gradyan kullandigi icin baslangic noktasi, ogrenme orani ve iterasyon sayisi sonucu dogrudan etkiler.
- Cok modlu fonksiyonlarda algoritma yerel minimumlara takilabilir.
- Cok buyuk ogrenme oranlari yakinsamayi bozabilir veya fonksiyon degerini kararsiz hale getirebilir.
