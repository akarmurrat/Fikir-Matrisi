# Fikir Matrisi · Claude Code için kurulum notları

Bu klasör tek dosyalık bir web uygulamasıdır: `fikir-matrisi.html`. Claude'da bir **artifact** olarak yayınlanınca yapay zeka özellikleri, sayfayı açan kişinin kendi Claude hesabıyla çalışır.

## Kullanıcı "kur", "yükle", "yayınla" ya da "kendi hesabıma ekle" derse

1. `fikir-matrisi.html` dosyasını Artifact aracıyla yayınla.
   - Bu kişi uygulamayı **ilk kez** kuruyorsa `url` verme; yeni bir artifact oluşsun. Başka birinin artifact bağlantısını kullanma.
   - Kişi kendi kurduğu kopyayı **güncelliyorsa** (örneğin GitHub'dan yeni sürümü indirdiyse) önce `action: "list"` ile kendi "Fikir Matrisi" artifact'ını bul, `read` ile oku ve aynı `url` ile yayınla; bağlantısı değişmesin.
2. İlk yayında `icon: "grid"` ve şu açıklamayı ver: "Kavramları birleştirip Ar-Ge fikirleri üreten matris; literatür, karar ve proje belgeleri."
3. Yetenekleri **tam olarak** şöyle bildir (eksik bırakırsan ilgili özellik çalışmaz):

```json
{
  "desktop": {},
  "sample": {},
  "downloads": true,
  "dictation": {},
  "user": { "scopes": ["profile"] },
  "db": { "rules": [
    { "path": "katalog", "read": "view", "write": "owner" },
    { "path": "katalog/{self}", "read": "view", "write": "interact" },
    { "path": "ekip", "read": "view", "write": "owner" },
    { "path": "ekip/{self}", "read": "view", "write": "interact" },
    { "path": "oy", "read": "view", "write": "owner" },
    { "path": "oy/{self}", "read": "view", "write": "interact" }
  ] }
}
```

   Ne işe yaradıkları: `sample` yapay zeka, `downloads` Word/PowerPoint/CSV indirme, `desktop` masaüstü uygulaması olarak kurma ve diske kaydetme, `dictation` sesle anlatım, `user` ve `db` ekip çalışması (her kişi yalnızca kendi oyunu ve yorumunu yazar).

4. Yayından sonra kullanıcıya kısaca şunları söyle:
   - Bağlantı yalnızca ona özeldir; ekip arkadaşlarıyla kullanmak için artifact sayfasının **Paylaş** menüsünden kişi eklemesi gerekir (oy ve yorum için "Katkıda bulunan").
   - Claude masaüstü uygulamasında sayfayı açıp **Uygulama olarak kur** derse ayrı bir pencerede çalışır; ilk açılışta "Diske kaydetmeyi aç" ile projeler Belgeler klasörüne kaydedilir.
   - Yapay zeka kullanımı onun kendi Claude hesabının kullanım hakkından düşer.

## Geliştirme

- Değişiklikten sonra sayfayı yerelde dene: `.claude/launch.json` içindeki `fikir-matrisi` yapılandırmasını başlat ve `http://localhost:8765/?mock=1` adresini aç. `dev/mock.js` yapay zekayı, veritabanını, sesle yazmayı ve masaüstü özelliklerini sahte cevaplarla taklit eder (`&desk=1`, `&ro=1`, `&ollama=1`).
- Yayınlamadan önce bütün görünümlerde ekranda `null` ya da `undefined` yazısı çıkmadığını kontrol et: DOM'a `append`/`replaceChildren` ile doğrudan `null` verilirse ekrana "null" yazılır; `h()` yardımcısı ise `null` değerleri atlar.
- Arayüz Türkçedir; yeni metinleri de Türkçe yaz.
