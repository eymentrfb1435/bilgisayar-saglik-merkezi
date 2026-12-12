# Bilgisayar Sağlık Merkezi

Windows için kurulum gerektirmeyen masaüstü uygulaması.

## Başlatma

`Baslat.bat` dosyasına çift tıklayın. Windows PowerShell 5.1 gerekir. Yönetici izni istemez.

## Neler gösterir?

- Windows sürümü, cihaz modeli, işlemci, bellek modülleri, grafik birimleri, fiziksel diskler ve bölümler, anakart/BIOS, pil ve etkin ağ bağdaştırıcıları; IPv4, ağ geçidi, DNS ve bağlantı hızı.
- Windows Update'in anlık hizmet durumları ve Windows'un listelediği en son KB düzeltmesi; tek tıkla Windows Update ayarlarını açma bağlantısı. KB listesi tüm güncelleme geçmişini kapsamayabilir.
- Windows başlangıç kayıtlarının adı ve BitLocker birimlerinin şifreleme/koruma durumu; kurtarma anahtarları gösterilmez.
- TPM hazır/etkin durumu ve yönetici izniyle okunabildiğinde Güvenli Önyükleme durumu.
- Cihaz şifreleme ayarlarına yerleşik Windows bağlantısı; uygulama şifreleme ayarlarını değiştirmez.
- Uzak Masaüstü yerel ayarı, hizmeti ve yerleşik gelen güvenlik duvarı kurallarının durumu; dış ağ erişimi varsayımı yapmaz.
- Sağlık bulgularından Depolama ve Başlangıç ayarlarına, aygıt bulgularından Aygıt Yöneticisi'ne, hata kayıtlarından Olay Görüntüleyicisi'ne ve Güvenilirlik Geçmişi'ne hızlı geçiş.
- Pil algılanan cihazlarda Windows pil kullanım raporunu üretip açma; kaydetme yeri kullanıcı tarafından seçilir.
- Tarama anındaki işlemci yükü ve bellek kullanımı; düşük boş alan uyarıları ve Windows Storage sağlayıcısı sunuyorsa disk sağlık durumu.
- Sağlık sekmesinde tarama anında en çok RAM kullanan 8 süreç; PID ve bellek miktarı gösterilir, süreçler kapatılmaz ve bu liste dışa aktarılan rapora girmez.
- Aygıt Yöneticisi'nin bildirdiği takılı aygıt hata kodları ve güvenli sürücü inceleme adımları.
- Son 14 gün içindeki Sistem, Uygulama ve etkinse Windows Update günlüklerinde en az 3 defa görünen kritik/hata grupları (günlük başına en fazla 2.000 kayıt).
- Sık rastlanan hata türleri için güvenli, adım adım inceleme önerileri.
- Windows Defender Güvenlik Duvarı'nın etki alanı, özel ve genel profil durumları, gelen/giden varsayılan davranışları ve etkin ağ türü.
- Windows Defender Antivirus durumu, gerçek zamanlı koruma, güvenlik tanımı yaşı ve son hızlı tarama bilgisi (Windows tarafından paylaşılırsa).
- Sistem özellikleri, sağlık bulguları, aygıt sorunları, hata kayıtları ve koruma durumu için dışa aktarılabilir metin raporu.
- Raporlarda bilgisayar adı, ağ adı, IP/MAC adresleri ve ham olay iletileri varsayılan olarak gizlenir; dışa aktarmadan önce isteğe bağlı olarak eklenebilir.

Uygulama bilgisayarda otomatik değişiklik yapmaz; güvenlik duvarı ve Defender durumunu yalnızca okur. Donanım sıcaklığı ölçmez ve kesin arıza teşhisi koymaz. Anlık CPU/RAM ölçümleri kısa süreli örneklerdir. Windows'un, güvenlik sağlayıcısının veya üreticinin paylaşmadığı bilgiler görünmeyebilir. Günlükler yoğun olduğunda olay kaydı sayısı sınırlıdır.

## Ders Planlayıcısı

Kurulumsuz ders çalışma masaüstü uygulamasını `BaslatDersPlani.bat` dosyasına çift tıklayarak açabilirsiniz. Kullanım bilgileri için [`README-DersPlani.md`](README-DersPlani.md) dosyasına bakın.
