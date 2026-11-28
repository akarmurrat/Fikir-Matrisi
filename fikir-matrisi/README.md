# Fikir Matrisi

**Kavramları birleştir, temelden ileri Ar-Ge'ye uzanan yeni fikirler üret.**

Fikir Matrisi, kavramları satır ve sütunlara dizip her kesişimden yapay zekayla yeni teknoloji, ürün ve Ar-Ge fikirleri çıkaran bir araçtır. Beğenilen fikirler bir üst seviyeye taşınıp yeniden birleştirilir; böylece fikirler soyut teknolojiden somut ürüne ve proje önerisine doğru ilerler.

> *English summary:* Fikir Matrisi ("Idea Matrix") is a single-file web app for combinatorial R&D ideation. Concepts are placed on the rows and columns of a matrix; an AI model proposes a ladder of ideas (basic → advanced → frontier R&D) for every intersection. Selected ideas become the concepts of the next level. It also scores ideas, critiques them from expert viewpoints, and drafts reports, TÜBİTAK / Horizon Europe proposal outlines and slide decks (Word / PowerPoint export). The UI is in Turkish; generated content can be Turkish or English.

## Özellikler

- **Fikir matrisi:** Tek liste (A × A) ya da çapraz (satır × sütun) mod. Her hücrede temel, gelişmiş ve ileri Ar-Ge kademelerinden oluşan bir seçenek merdiveni, TRL, yenilik ve zorluk puanları.
- **Seviyeler:** Seçilen fikirler bir sonraki seviyenin kavramları olur; fikrin soy ağacı seviyeler boyunca izlenir.
- **Kavram sihirbazı:** Kavramları elle yazma, yapay zekaya kavram haritası çıkartma, sorularla birlikte seçme, **problemden başlama** (problem analizi ve umut veren kesişimler) ya da **hikâyeni anlatma**: durumunu serbest metinle anlatırsın; yapay zeka olay özetini, amacı ve başlıkları çıkarır, belirsiz noktaları sorar. Başlıkları düzenleyip satır ya da sütun tarafına ayırırsın, istersen düzeltmeni yazıp yeniden düzenletirsin; onayından sonra her başlık en basitten en karmaşığa kavramlara dönüşür ve matrise aktarılır.
- **Şirket × Fırsat:** Şirketin ürün, hizmet ve mevcut işlerini dış fırsatlarla (kurum imkânı, yeni teknoloji, destek çağrısı, etkinlik) ve hedef sektör isterleriyle birleştirir. Her fikirde işbirliği notu (ortak, tarafların katkısı, destek programı, ilk adım), kurum–sanayi işbirliği önerisi şablonu ve çalıştay hazırlık paketi (özet, sorular, tanıtım metni, 5 slayt).
- **Talep → Çözüm:** Müşteri talebinden (ürün, yıllık adet, mevcut hat, kısıtlar) ve şirket yetkinliğinden üç alternatif çözüm konsepti (temel, dengeli, ileri). Takt süresi ve hedef çevrim formülle hesaplanır; her konseptin istasyonları, darboğazı, yıllık kapasitesi ve tahmini geri ödemesi sayfada kontrol edilir, istasyon süreleri elle düzeltilebilir. Şartname metninden alan doldurma, müşteriye sorulacak sorular, Word teknik öneri ve PowerPoint müşteri sunumu.
- **Fikir kalitesi:** 40 TRIZ buluş prensibi (hazır set ve yapay zeka seçimi), SCAMPER ile fikir evrimleştirme.
- **Yetkinlik profili:** Ekipman, ekip, bütçe ve kısıtlar; fikirler ve puanlar bu imkânlara göre hazırlanır, her fikirde "Bizim imkânlarımızla" değerlendirmesi çıkar.
- **Değerlendirme:** Ağırlıklı puanlama, yenilik × yapılabilirlik haritası, kısa liste ve yapay zeka karşılaştırması, uzman gözüyle eleştiri, fikirle sohbet.
- **Literatür ve özgünlük:** Seviyedeki fikirlerin ön taraması (yapılmış, kısmen yapılmış, yeni görünüyor, belirsiz); sonuç matris hücrelerinde işaretlenir ve matrisin altında listelenir. Her fikir için ayrıntılı analiz: dünyada ve Türkiye'de durum, boşluk, katkı yolları (bilimsel ya da uygulama/yerlileştirme), bilimsel doğrulama ve yapılabilirlik, literatürden doğan yeni fikirler. Gerçek kaynaklar RIS, BibTeX, CSV ya da düz metin olarak eklenir; analiz bu kaynaklara dayanarak yenilenir, kaynakların fikirle ilişkisi ve bu konuda çalışan araştırmacılar gösterilir. claude.ai içindeki sayfa dış sitelere bağlanamadığı için orada yapay zekanın ön taraması doğrulanmamış olarak işaretlenir; yayın ve kişi adı uydurulmaz. `baslat.cmd` ile açılan sürümde **otomatik literatür araması** çalışır: OpenAlex'te gerçek yayınları arar (kurum, ülke, atıf ve özetle), Türkiye adresli yayınları ayrıca sayar ve süzer, yapay zekaya sonuçların fikirle ilgisini değerlendirtir, seçilenleri kaynak olarak ekler; elle eklenen kaynakları OpenAlex ve Crossref'te doğrular ve bulunamayanları işaretler. Ön taramada her fikir için OpenAlex'teki toplam ve Türkiye adresli yayın sayısı gösterilir. OpenAlex ücretsiz bir API anahtarı ister (openalex.org/settings/api); anahtarsız aramalar paylaşılan küçük bir kotadan düşer, kota biterse Semantic Scholar'a geçilir. Rapor ve proje taslakları bu sonuçları kullanır.
- **Karar takibi ve portföy:** Her fikre durum (Fikir, İnceleniyor, Doğrulama deneyinde, Proje, Rafa kaldırıldı), sorumlu, kontrol tarihi ve karar notu; karar geçmişi saklanır. Portföy panosu kısa listedeki ve durumu verilen fikirleri bütün seviyelerden gösterir, tarihi geçenleri uyarır.
- **Doğrulama deneyi:** Fikrin en riskli varsayımını 2-6 haftada test eden en küçük deney; ölçülebilir başarı ölçütü ve vazgeçme koşuluyla. Sonuç (geçti, kaldı) karar durumuna bağlanır.
- **Karar dosyası:** Yöneticiye tek sayfa: öneri (başla, önce doğrula, rafa kaldır), neden şimdi, neden biz, yapmazsak ne olur, en güçlü üç itiraz ve cevapları, iddiaların dayanakları, gereken kaynak, ilk 90 gün. Word ve Markdown.
- **Tekrar ve sıradanlık kontrolü:** Aynı fikrin tekrarlarını gruplar, ayırt edici olmayan fikirleri işaretler.
- **Geri al:** Matrisi yeniden oluşturma, silme, yeni seviye kurma gibi büyük değişikliklerden önce anlık görüntü alınır; son 8 adım geri alınabilir.
- **Excel (CSV) dışa aktarma**, güncel destek çağrıları listesi (raporlarda önce bunlar önerilir) ve adım adım yol haritası.
- **Ekip çalışması** (claude.ai'deki paylaşılan sayfada): Proje ekiple paylaşılır; sayfaya erişimi olan ekip arkadaşları açıp fikirlere 1-5 puan ve yorum verir. Puanlar ve yorumlar herkese canlı görünür; ekip ortalaması fikrin ayrıntısında, değerlendirme tablosunda, portföyde ve CSV'de çıkar. Her kişi yalnızca kendi oyunu ve yorumunu değiştirebilir. Erişim, sayfanın Paylaş menüsünden verilir (oy ve yorum için "Katkıda bulunan" yetkisi). Ekip arkadaşının açtığı proje bir kopyadır; oylar dışındaki değişiklikler yalnızca onda kalır, paylaşan güncelleyince "Güncel sürümü yükle" çıkar.
- **Kör oylama:** Ekip projelerinde varsayılan olarak açık; herkes kendi puanını verene kadar ekibin puanlarını ve yorumlarını görmez, böylece ilk görülen puan kararı etkilemez. Ekranda uygulanır, veritabanı düzeyinde gizlilik değildir. Paylaşan kişi kapatabilir.
- **Sesle anlatım:** Hikâye, problem, düzeltme, müşteri metni, fırsat notu ve fikirle sohbet kutularında mikrofon düğmesi; konuşulanlar yazıya dökülüp kutuya eklenir (claude.ai'nin ana penceresinde, Chromium tabanlı tarayıcılarda).
- **Bölgeden matris:** Haritanın dört bölgesinden (hedef bölge, uzun vadeli Ar-Ge, hızlı kazanım, düşük öncelik) birini seçip o bölgenin fikirlerinden yeni bir seviye kurma: kendi aralarında (A × A) ya da başka bir bölgeyle çapraz. 6'dan fazla fikir varsa yapay zeka benzerleri gruplar; her bölgenin hedef cümlesi yeni seviyenin odağı olarak fikir üretimine eklenir.
- **Belgeler:** Ar-Ge fikir raporu (arama rehberiyle), TÜBİTAK 1501 / 1505 / 1507 ve Horizon Europe proje taslağı (iş paketleri ve Gantt), sunum. Markdown, Word (.docx) ve PowerPoint (.pptx) çıktısı. Türkçe ve İngilizce.

## Nasıl çalışır

Bütün uygulama tek bir dosyadır: [`fikir-matrisi.html`](fikir-matrisi.html). Derleme adımı ya da bağımlılık yoktur; PowerPoint çıktısı için gereken kütüphane (PptxGenJS) ilk kullanımda CDN'den yüklenir.

Yapay zeka özellikleri **Claude Artifacts çalışma ortamını** kullanır (`window.claude.use("sample")`). Bu yüzden:

- Dosya **Claude içinde bir artifact olarak** yayınlandığında bütün özellikler çalışır ve yapay zeka, sayfayı açan kişinin kendi Claude hesabını kullanır. Artifact şu yetenekleri bildirir: `sample`, `downloads`, `desktop`, `dictation`, `user`, `db` (tam liste ve erişim kuralları [`CLAUDE.md`](CLAUDE.md) dosyasında).
- Claude masaüstü uygulamasında **"Uygulama olarak kur"** ile kendi penceresi olan bir masaüstü uygulamasına dönüşür. Disk izni verildiğinde projeler `Belgeler/Fikir Matrisi/*.fikir.json` olarak otomatik kaydedilir, çıktılar `Belgeler/Fikir Matrisi/Çıktılar/` klasörüne yazılır.
- Dosya doğrudan bir tarayıcıda açılırsa arayüz çalışır ama yapay zeka özellikleri kapalıdır; fikirler elle girilebilir.

## Kendi Claude hesabına kurulum

Üç yol var; ihtiyacına göre birini seç.

### 1. Bağlantıyı paylaşmak (en kolayı)

Uygulamayı yayınlamış biri, artifact sayfasının **Paylaş** menüsünden seni ekler. Bağlantıyı açtığında uygulama çalışır; yapay zeka senin Claude hesabını kullanır, projelerin senin tarayıcında saklanır.

- Kurulum gerekmez ve uygulama güncellendiğinde sen de yeni sürümü görürsün.
- Aynı bağlantıyı kullanan herkes aynı **ekip alanını** görür: paylaşılan projeler ve oylar ortaktır. Birbirini tanımayan gruplar için ayrı kurulum daha uygundur.
- Kuruluşun dışındaki kişilerde bazı özellikler (ekip oylaması, sesle anlatım, diske kaydetme) kapalı kalabilir.

### 2. Kendi kopyanı yayınlamak (önerilen)

Kendi bağlantın, kendi ekip alanın olur. Hesabında **Claude Code** (Claude masaüstü uygulamasındaki Code sekmesi) olması gerekir.

1. Bu depoyu indir: GitHub'da **Code → Download ZIP** ve zip'i bir klasöre çıkar (ya da `git clone`).
2. Claude masaüstü uygulamasında **Code** sekmesini aç ve bu klasörü seç.
3. Claude'a şunu yaz: **"Fikir Matrisi'ni kendi hesabıma kur."**
   Claude, klasördeki [`CLAUDE.md`](CLAUDE.md) dosyasındaki ayarlarla uygulamayı senin hesabına yayınlar ve bağlantını verir.
4. Bağlantıyı aç. İstersen Claude masaüstü uygulamasında **Uygulama olarak kur** de; ayrı bir pencerede çalışır.

Yeni sürüm çıktığında depoyu yeniden indir ve aynı klasörde Claude'a **"Fikir Matrisi'ni güncelle"** de; bağlantın değişmez.

### 3. Claude olmadan, bilgisayarında çalıştırmak

Windows'ta `baslat.cmd` dosyasına çift tıkla; uygulama tarayıcıda açılır. Yapay zeka için bilgisayarında bir model (Ollama, LM Studio) ya da kendi API anahtarınla OpenAI, Gemini veya OpenRouter gerekir; ayrıntılar aşağıda. Bu sürümde otomatik literatür araması da çalışır, ekip çalışması ve sesle anlatım yoktur.

### İnternetsiz çalışma: yerel model

Uygulama Claude yerine bilgisayarda çalışan bir modelle de çalışabilir (Ollama, LM Studio ya da OpenAI uyumlu herhangi bir sunucu, örneğin şirket içi bir vLLM sunucusu). Bu durumda istekler bilgisayarın dışına çıkmaz.

1. [Ollama](https://ollama.com)'yı kur ve bir model indir: `ollama pull qwen3:8b`
2. Proje klasöründeki `baslat.cmd` dosyasına çift tıkla. Uygulama `http://localhost:8765` adresinde, tarayıcıda açılır.
3. **Model kıyaslama** bölümünde "Yerel model"i seç, "Modelleri getir" ve "Bağlantıyı test et" de.

claude.ai içindeki sayfa, tarayıcı güvenliği nedeniyle yerel modele bağlanamaz; yerel model yalnızca `baslat.cmd` ile açılan sürümde çalışır. LM Studio'da sunucu ayarlarından CORS açılmalıdır.

### Bulut API: ChatGPT, Gemini ve diğerleri

`baslat.cmd` ile açılan sürümde **Model kıyaslama › AI motoru › Bulut API** seçilip kendi API anahtarınla başka modeller kullanılabilir:

- **OpenAI** (GPT ve o serisi): anahtar [platform.openai.com](https://platform.openai.com/api-keys) adresinden alınır.
- **Google Gemini**: anahtar [Google AI Studio](https://aistudio.google.com/apikey) adresinden alınır.
- **OpenRouter**: tek anahtarla birçok sağlayıcının modeli ([openrouter.ai](https://openrouter.ai/keys)).

API kullanımı ChatGPT Plus ya da Gemini aboneliğinden ayrı ücretlendirilir; Codex ve Antigravity gibi uygulamalar abonelikle model olarak bağlanamaz. Anahtar yalnızca o tarayıcıda saklanır. Bu seçenekte istekler (fikirler, yetkinlik profili, şirket ve müşteri bilgileri) seçilen sağlayıcıya gider. Anahtarı ve modeli girilmiş her sağlayıcı model kıyaslamada ayrı bir seçenek olarak görünür.

### Model kıyaslama

**Model kıyaslama** bölümü aynı sabit testi (örnek proje üzerinde fikir üretimi, fikir ayrıntısı, puanlama, TRIZ seçimi, Ar-Ge raporu) her modelde çalıştırır. Uygulama her cevabın JSON biçimini, istenen alanları, liste uzunluklarını, Türkçe yazılıp yazılmadığını ve basit mantık kontrollerini (ör. ileri Ar-Ge fikrine temel fikirden yüksek yenilik vermek) kendisi puanlar ve süreyi ölçer. Fikirlerin kalitesini kullanıcı, model adları gizliyken 1-5 arası puanlar. Claude sonuçları claude.ai'de, yerel model sonuçları yerel sürümde alınıp `.kiyas.json` dosyasıyla tek yerde toplanabilir.

Veriler sunucuya gönderilmez: proje tarayıcı hafızasında ya da masaüstü uygulamasında yerel diskte durur. **Dışa aktar / İçe aktar** ile proje `.fikir.json` dosyası olarak taşınabilir.

## Geliştirme

`dev/` klasöründe, sayfayı gerçek yapay zeka olmadan deneyen küçük bir düzenek var:

- `dev/serve.ps1`: Sayfayı `http://localhost:8765` adresinde sunan PowerShell sunucusu. Artifact ortamının eklediği HTML iskeletini taklit eder.
- `dev/mock.js`: `?mock=1` ile açıldığında `window.claude` yerine geçer ve her yapay zeka isteğine sabit, örnek cevaplar verir. `&desk=1` eklenirse masaüstü uygulaması modunu (bellekte sahte bir dosya sistemiyle) taklit eder. `&ollama=1` eklenirse `window.claude` olmadan, sahte bir Ollama sunucusuyla yerel modu taklit eder (`&down=1`: sunucu kapalı).

Çalıştırmak için proje klasöründe:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File dev/serve.ps1 -Root .
```

Sonra tarayıcıda `http://localhost:8765/?mock=1` ya da `http://localhost:8765/?mock=1&desk=1` adresini aç. Claude Code kullanıyorsan `.claude/launch.json` aynı sunucuyu önizleme panelinde başlatır.

## Yol haritası

- Gerçek literatür ve patent taraması (OpenAlex, Semantic Scholar, Lens, EPO) ve kaynak gösteren raporlar
- Yerel literatür kütüphanesi (haftalık güncellenen, RAG ile raporlara kaynak sağlayan)
- Tek dosyalık kurulum paketi (yazı tipleri ve PptxGenJS gömülü, tamamen çevrimdışı)
- Ekip çalışması: ortak projeler, yorum ve oylama

## Lisans

[MIT](LICENSE). Kullanabilir, değiştirebilir, dağıtabilir ve ticari amaçla kullanabilirsin; dağıttığın kopyalarda lisans metni ve telif satırı korunmalıdır. Yazılım "olduğu gibi" sunulur, hiçbir garanti verilmez.

Yapay zekanın ürettiği fikir, rapor ve taslaklar birer başlangıç noktasıdır; teknik doğruluklarını, kaynaklarını ve destek programı koşullarını kullanmadan önce kendin doğrula.

Uygulamanın kullandığı dış bileşenler: [PptxGenJS](https://github.com/gitbrent/PptxGenJS) (MIT, PowerPoint çıktısı için ilk kullanımda CDN'den yüklenir) ve Google Fonts yazı tipleri Inter, Space Grotesk, JetBrains Mono (SIL Open Font License).
