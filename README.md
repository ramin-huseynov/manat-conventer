# Manat Converter

Azərbaycan Mərkəzi Bankının gündəlik rəsmi məzənnələrindən istifadə edən Flutter tətbiqi. Valyutaların siyahısına baxmaq, axtarış etmək və bir valyutanı digərinə çevirmək olar.

## Funksiyalar

- Azərbaycan Mərkəzi Bankının bugünkü rəsmi məzənnələri
- Valyuta siyahısı: ad, nominal və manatla qiymət
- Ad və ya koda görə axtarış
- İki valyuta arasında konvertor və valyutaların yerini dəyişən düymə
- Yüklənmə göstəricisi və xəta halında "Yenidən cəhd et" düyməsi

## Ekran görüntüləri

<img src="screenshots/converter.png" alt="Konvertor ekranı" width="250">
<img src="screenshots/list.png" alt="Valyuta siyahısı" width="250">

## Necə işlətmək

Flutter quraşdırılmış olmalıdır. iOS üçün Xcode və simulyator lazımdır. Məlumat `cbar.az` saytından gəldiyi üçün internet bağlantısı da tələb olunur.

```
git clone https://github.com/ramin-huseynov/manat-converter.git
cd manat-converter
flutter pub get
flutter run
```

## Məlumat mənbəyi

Məzənnələr [Azərbaycan Mərkəzi Bankının](https://www.cbar.az) gündəlik rəsmi XML məlumatından götürülür. Qiymətlər manatla verilir. Bunlar rəsmi məzənnələrdir, bankların alış-satış qiymətləri deyil.