<div dir="rtl">

# Screen Recording 1.3.1 لصور Enigma2 مفتوحة المصدر

</div>

> [!CAUTION]
> **⚠️ We do not support illegal viewing, sharing or distribution of TV channels. This plugin and all our videos are for educational purposes only.**<br>
> **⚠️ نحن لا ندعم المشاهدة أو المشاركة أو النشر غير القانوني للقنوات التلفزيونية. هذه الإضافة وجميع فيديوهاتنا لأغراض تعليمية فقط.**<br>
> **⚠️ Nepodporujeme nelegálne sledovanie, zdieľanie ani šírenie TV kanálov. Plugin aj všetky naše videá slúžia len na vzdelávacie účely.**<br>
> **⚠️ Wir unterstützen kein illegales Ansehen, Teilen oder Verbreiten von TV-Sendern. Dieses Plugin und alle unsere Videos dienen nur Lernzwecken.**<br>
> **⚠️ Ní thacaímid le féachaint, comhroinnt ná scaipeadh mídhleathach cainéal teilifíse. Is chun críocha oideachais amháin atá an breiseán seo agus ár bhfíseáin go léir.**

<div dir="rtl">

🌐 [English](README.md) · **العربية** · [Slovensky (PDF)](docs/manual/Screen-Recording-Manual-SK.pdf)

**تصميم Mardo22** · YouTube: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)** · للتواصل: settvbox4u@gmail.com

طوال نحو 16 سنة من Enigma2 – ومنذ أول أجهزة 4K – لم يكن بالإمكان سوى **التقاط صورة** للشاشة.
**Screen Recording هي أول إضافة تسجّل الشاشة نفسها كفيديو حقيقي.** صُنعت للشروحات: شغّلها من قائمة الإضافة،
افعل ما تريد عرضه، ثم أوقفها، فيُحفظ الفيديو الجاهز على القرص الصلب، وتظهر رسالة على التلفاز عندما يصبح جاهزاً.

**الإصدار الحالي: 1.3.1** – حزمة مُترجمة لـ ARMv7 (الجهاز لا يحتاج إلى بناء أي شيء).

🎬 شاهد الفيديو:

- **العربية:** [تسجيل شاشة Vu+ Ultimo 4K بلا كمبيوتر ولا جهاز التقاط – شرح إضافة Screen Recording](https://youtu.be/DBMWXhEvJKo)
- **English:** [Record Your Vu+ Ultimo 4K Screen – No PC, No Capture Card (Full Plugin Guide)](https://youtu.be/CHwbxud1i9c)
- **#shorts:** [توقف عن تصوير التلفاز بهاتفك](https://youtu.be/an-RgEkZnt4) · [3 طرق لتسجيل شاشة جهازك](https://youtu.be/YPNG4TwLC_4) · [من التلفاز إلى هاتفك بلا كابل](https://youtu.be/rEmoKG3Egzc)

📺 قناة YouTube: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)**

🌐 **الدليل خطوة بخطوة على موقعنا:** [العربية](https://settvbox4u.com/ar/screen-recording/guide/) · [English](https://settvbox4u.com/screen-recording/guide/)

📄 دليل الاستخدام (PDF): [العربية](docs/manual/Screen-Recording-Manual-AR.pdf) · [English](docs/manual/Screen-Recording-Manual-EN.pdf) · [Slovensky](docs/manual/Screen-Recording-Manual-SK.pdf) · [Deutsch](docs/manual/Screen-Recording-Manual-DE.pdf)

## الجديد في الإصدار 1.3.1
- **تعمل الآن على EGAMI أيضا**: حزمة واحدة لإصدار Python 3.13 (EGAMI 11.0) وإصدار Python 3.14 (OpenBlackHole 6.0.005).
- **إلغاء الدمج** يعمل الآن على EGAMI أيضا: يتوقف الدمج خلال ثوان قليلة وتبقى أجزاء التسجيل محفوظة.

## الجديد في الإصدار 1.3
- **قنوات 4K**: يمكن تسجيلها بوضع HD 720p (25 صورة في الثانية) أو FHD 1080p (12.5 صورة في الثانية) مع القوائم والصوت. يحتاج التسجيل مؤقتا إلى نحو 2 جيجابايت من المساحة لكل دقيقة. بعض قنوات 4K المشفرة لا ترسل الصوت. تم الاختبار على Vu+ Ultimo 4K.
- **التحديث عبر الإنترنت**: عند فتح الإضافة تبحث على GitHub عن إصدار جديد، ولا تثبته إلا بعد موافقتك. ويمكن إيقاف ذلك من الإعدادات. أما الإصدارات من 1.0 إلى 1.2 فتحتاج إلى تثبيت الإصدار 1.3 يدويا مرة واحدة.

## الجديد في الإصدار 1.2
- **قوائم باللغة العربية** من اليمين إلى اليسار. اللغات: العربية، English، Slovensky، Deutsch.
- **المشاهدة على الهاتف والكمبيوتر**: امسح رمز QR، ثم شاهد تسجيلاتك أو نزلها من المتصفح، أو افتحها في VLC. تعمل الصفحة داخل شبكة المنزل فقط وهي بلا كلمة مرور، لذلك أوقفها عندما لا تحتاج إليها. وتتوقف تلقائيا بعد ساعتين دون استخدام.
- **قنوات IPTV**: يمكن تسجيلها بوضع HD 720p ووضع FHD 1080p.
- **نافذة الدمج** مع نسبة التقدم، وتبقى مفتوحة بعد الإيقاف، بأزرار واضحة: إلغاء وخروج والتسجيلات.
- **حفظ آمن**: تتأكد الإضافة من أن القرص يعمل فعلا، وتنشئ المجلد وتعرض المساحة الحرة.
- **حماية التيونر**: البحث عن القنوات في إضافة أخرى لا يؤثر على التسجيل الجاري.
- شكل جديد: كل الخيارات في قائمة واحدة، والنص تحت الأزرار الملونة، وشعار جديد.

## أوضاع التسجيل الثلاثة
| الوضع | ما الذي يُسجَّل | النتيجة |
|---|---|---|
| **HD 720p** | القناة + القوائم، 1280×720، من مُرمِّز الجهاز العتادي | ملف MKV واحد جاهز بعد ثوانٍ من الإيقاف (قنوات IPTV تُدمج بعد الإيقاف) |
| **FHD 1080** | القناة بجودتها الأصلية بكل المسارات الصوتية + القوائم بدقة 1920×1080 | يُدمَج في ملف MKV واحد في الخلفية بعد الإيقاف |
| **فقط قوائم OSD** | القوائم و EPG وشريط المعلومات فقط (بدون صورة القناة) | ملف `.mov` بلا فقدان للتحرير، مع ملف MKV للتلفاز |

تُحفظ التسجيلات في `/media/hdd/movie/ScreenRecording` (يمكن تغيير المجلد في الإعدادات).
تُنسخ القناة من بث الجهاز نفسه. وفي قنوات 4K فقط تؤخذ الصورة كما جهزها الجهاز للتلفاز.

## صور الشاشة (الإصدار 1.3، Vu+ Ultimo 4K، OpenBH 6.0)

| النافذة الرئيسية | أثناء التسجيل |
|---|---|
| ![](docs/images/ar/01-main.jpg) | ![](docs/images/ar/02-rec.jpg) |

| على قناة 4K | التحديث عبر الإنترنت (مثال) |
|---|---|
| ![](docs/images/ar/09-main-4k.jpg) | ![](docs/images/ar/10-update.jpg) |

| الدمج | التسجيلات |
|---|---|
| ![](docs/images/ar/03-merge.jpg) | ![](docs/images/ar/04-list.jpg) |

| الإعدادات | المشاهدة على الهاتف والكمبيوتر |
|---|---|
| ![](docs/images/ar/05-set.jpg) | ![](docs/images/ar/06-phone.jpg) |

| تسجيلاتك على الهاتف | فتح في VLC |
|---|---|
| ![](docs/images/ar/07-web-list.jpg) | ![](docs/images/ar/08-web-vlc.jpg) |

## تم الاختبار
✅ **Vu+ Ultimo 4K · OpenBlackHole 6.0.005 · Python 3.14**

✅ **Vu+ Ultimo 4K · EGAMI 11.0 · Python 3.13**

سُجِّلت الأوضاع الثلاثة بالصوت؛ تُلتقط القوائم والقناة المباشرة معاً.
ستُضاف صور OE-Alliance الأخرى (OpenATV) هنا بعد اختبارها.

## التثبيت
الأسهل – عبر المُثبِّت (telnet أو SSH بصلاحية root):

</div>

```sh
wget -qO /tmp/sr-install.sh https://github.com/Mardo22/ScreenRecording-Enigma2-OpenSource/releases/latest/download/install.sh && sh /tmp/sr-install.sh
```

<div dir="rtl">

يجد المُثبِّت الصورة ونسخة Python ونوع المعالج، ويحمّل الحزمة المناسبة، ويتحقق من SHA-256، ثم يثبّتها.
الأمر `sh /tmp/sr-install.sh --check` يتحقق فقط دون تثبيت.

**يدوياً:** حمّل الملف `enigma2-plugin-extensions-screenrecording_1.3.1_py3.13-3.14_armv7ahf-neon.ipk` من آخر [إصدار](../../releases/latest) (الملف نفسه لإصداري Python 3.13 و 3.14)، انسخها إلى `/tmp` في الجهاز، ثم:

</div>

```sh
opkg install /tmp/enigma2-plugin-extensions-screenrecording_1.3.1_py3.13-3.14_armv7ahf-neon.ipk
```

<div dir="rtl">

ثم أعد تشغيل الواجهة. تحقّق من التحميل يدوياً: يجب أن يطابق `sha256sum` ملف `SHA256SUMS.txt`.

## الاستخدام
افتح **Screen Recording** من قائمة الإضافات (Menu ← Plugins، أو القائمة الزرقاء، أو اللوحة الخضراء). ثم:
1. اختر الوضع (**HD 720p** أو **FHD 1080p** أو **فقط قوائم OSD**) واضغط **OK** أو الزر **الأخضر** للبدء.
2. مهلة البدء القصيرة (2 / 5 / 10 ثوان، بزري `<` `>`) تمنحك وقتا لإغلاق القائمة، ثم يبدأ التسجيل.
3. اعرض ما تريد. لا تغير القناة أثناء التسجيل.
4. افتح الإضافة من جديد واضغط **الأحمر** (إيقاف). تعرض النافذة تقدم الدمج، وتظهر رسالة على التلفاز عندما يصبح الفيديو جاهزا.
5. **الأزرق** = التسجيلات (تشغيل، حذف). **الأصفر** = الإعدادات (مهلة البدء، الدمج، اللغة، المجلد). **MENU** = حول الإضافة.

## الدليل (PDF)
دليل المستخدم الكامل بالصور:
- 🇸🇦 [العربية](docs/manual/Screen-Recording-Manual-AR.pdf)
- 🇬🇧 [English](docs/manual/Screen-Recording-Manual-EN.pdf)
- 🇸🇰 [Slovensky](docs/manual/Screen-Recording-Manual-SK.pdf)
- 🇩🇪 [Deutsch](docs/manual/Screen-Recording-Manual-DE.pdf)

## المتطلبات
`ffmpeg` (موجود في الصور أعلاه). لوضع **HD 720p** يحتاج الجهاز إلى مُرمِّز عتادي حر.
معالج ARMv7 بوحدة فاصلة عائمة عتادية (**armv7ahf-neon**)، و Python 3.13 أو 3.14.

## الترخيص
مجاني للاستخدام. **جميع الحقوق محفوظة.** تُوزَّع الإضافة بصيغة مُترجمة فقط. راجع [LICENSE](LICENSE).

## تنبيه
تسجّل الإضافة شاشة جهازك أنت فقط والقناة من بث جهازك أنت. لا تحتوي على قوائم قنوات ولا روابط IPTV ولا مفاتيح.

</div>
