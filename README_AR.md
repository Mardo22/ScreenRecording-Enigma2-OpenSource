<div dir="rtl">

# Screen Recording 1.0 لصور Enigma2 مفتوحة المصدر

</div>

> [!CAUTION]
> **⚠️ We do not support illegal viewing, sharing or distribution of TV channels. This plugin and all our videos are for educational purposes only.**<br>
> **⚠️ نحن لا ندعم المشاهدة أو المشاركة أو النشر غير القانوني للقنوات التلفزيونية. هذه الإضافة وجميع فيديوهاتنا لأغراض تعليمية فقط.**<br>
> **⚠️ Nepodporujeme nelegálne sledovanie, zdieľanie ani šírenie TV kanálov. Plugin aj všetky naše videá slúžia len na vzdelávacie účely.**<br>
> **⚠️ Wir unterstützen kein illegales Ansehen, Teilen oder Verbreiten von TV-Sendern. Dieses Plugin und alle unsere Videos dienen nur Lernzwecken.**<br>
> **⚠️ Ní thacaímid le féachaint, comhroinnt ná scaipeadh mídhleathach cainéal teilifíse. Is chun críocha oideachais amháin atá an breiseán seo agus ár bhfíseáin go léir.**

<div dir="rtl">

🌐 [English](README.md) · **العربية** · Slovensky (PDF)

**تصميم Mardo22** · YouTube: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)** · للتواصل: settvbox4u@gmail.com

طوال نحو 16 سنة من Enigma2 – ومنذ أول أجهزة 4K – لم يكن بالإمكان سوى **التقاط صورة** للشاشة.
**Screen Recording هي أول إضافة تسجّل الشاشة نفسها كفيديو حقيقي.** صُنعت للشروحات: شغّلها من قائمة الإضافة،
افعل ما تريد عرضه، ثم أوقفها، فيُحفظ الفيديو الجاهز على القرص الصلب، وتظهر رسالة على التلفاز عندما يصبح جاهزاً.

**الإصدار الحالي: 1.0** – حزمة مُترجمة لـ ARMv7 (الجهاز لا يحتاج إلى بناء أي شيء).

🎬 شاهد الفيديو: **[تسجيل شاشة وقوائم جهاز إنيجما 2](https://youtu.be/7dUEvvBFTyI)**
📺 قناة YouTube: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)**
📄 دليل الاستخدام (PDF): العربية · English · Slovensky *(يصدر مع الإصدار)*

## أوضاع التسجيل الثلاثة
| الوضع | ما الذي يُسجَّل | النتيجة |
|---|---|---|
| **HD 720p** | القناة + القوائم، 1280×720، من مُرمِّز الجهاز العتادي | ملف MKV واحد جاهز بعد ثوانٍ من الإيقاف |
| **FHD 1080** | القناة بجودتها الأصلية بكل المسارات الصوتية + القوائم بدقة 1920×1080 | يُدمَج في ملف MKV واحد في الخلفية بعد الإيقاف |
| **OSD only** | القوائم و EPG وشريط المعلومات فقط (بدون صورة القناة) | ملف `.mov` بلا فقدان للتحرير، مع ملف MKV للتلفاز |

تُحفظ التسجيلات في `/media/hdd/movie/ScreenRecording` (يمكن تغيير المجلد في الإعدادات).
**لا تُقرأ صورة التلفاز من الشاشة أبداً** – تُنسخ القناة من بث الجهاز نفسه.

## صور الشاشة (Vu+ Ultimo 4K، OpenBH 6.0)

| نافذة الإضافة | أثناء التسجيل (قائمة فوق القناة) |
|---|---|
| ![](docs/images/01-main-window.jpg) | ![](docs/images/02-recording.jpg) |
| **قائمة التسجيلات** | **الإعدادات** |
| ![](docs/images/03-recordings.jpg) | ![](docs/images/04-settings.jpg) |
| **OSD only** | **حول الإضافة** |
| ![](docs/images/05-osd-only.jpg) | ![](docs/images/06-about.jpg) |

## تم الاختبار
✅ **Vu+ Ultimo 4K · OpenBlackHole 6.X.X · Python 3.14**

سُجِّلت الأوضاع الثلاثة بالصوت؛ تُلتقط القوائم والقناة المباشرة معاً.
ستُضاف صور OE-Alliance الأخرى (OpenATV، EGAMI) هنا بعد اختبارها.

## التثبيت
الأسهل – عبر المُثبِّت (telnet أو SSH بصلاحية root):

</div>

```sh
wget -qO /tmp/sr-install.sh https://github.com/Mardo22/ScreenRecording-Enigma2-OpenSource/releases/latest/download/install.sh && sh /tmp/sr-install.sh
```

<div dir="rtl">

يجد المُثبِّت الصورة ونسخة Python ونوع المعالج، ويحمّل الحزمة المناسبة، ويتحقق من SHA-256، ثم يثبّتها.
الأمر `sh /tmp/sr-install.sh --check` يتحقق فقط دون تثبيت.

**يدوياً:** حمّل الحزمة المناسبة لنسخة Python لديك من آخر [إصدار](../../releases/latest)، انسخها إلى `/tmp` في الجهاز، ثم:

</div>

```sh
opkg install /tmp/enigma2-plugin-extensions-screenrecording_1.0_py3.14_armv7ahf-neon.ipk
```

<div dir="rtl">

ثم أعد تشغيل الواجهة. تحقّق من التحميل يدوياً: يجب أن يطابق `sha256sum` ملف `SHA256SUMS.txt`.

## الاستخدام
افتح **Screen Recording** من قائمة الإضافات (Menu ← Plugins، أو القائمة الزرقاء، أو لوحة OpenBh الخضراء). ثم:
1. اختر الوضع (**HD 720p** أو **FHD 1080** أو **OSD only**) واضغط **OK** – أو الزر **الأخضر** – للبدء.
2. مهلة بدء قصيرة (2 / 5 / 10 ثوانٍ، بزرّي `<` `>`) تُغلق القائمة ثم يبدأ التسجيل.
3. اعرض ما تريد، ثم اضغط **إيقاف** في الإضافة؛ يُحفظ الفيديو وتظهر رسالة على التلفاز.
4. **الأزرق** = التسجيلات (تشغيل، حذف). **الأصفر** = الإعدادات (المجلد، اللغة، مهلة البدء، OSD ← MKV). **MENU** = حول الإضافة.

## الدليل (PDF)
دليل المستخدم الكامل بالصور:
- 🇸🇦 [العربية](docs/manual/Screen-Recording-Manual-AR.pdf)
- 🇬🇧 [English](docs/manual/Screen-Recording-Manual-EN.pdf)
- 🇸🇰 [Slovensky](docs/manual/Screen-Recording-Manual-SK.pdf)
- 🇩🇪 [Deutsch](docs/manual/Screen-Recording-Manual-DE.pdf)

## المتطلبات
`ffmpeg` (موجود في الصور أعلاه). لوضع **HD 720p** يحتاج الجهاز إلى مُرمِّز عتادي حر.
معالج ARMv7 بوحدة فاصلة عائمة عتادية (**armv7ahf-neon**)، و Python 3.14 أو 3.13.

## الترخيص
مجاني للاستخدام. **جميع الحقوق محفوظة.** تُوزَّع الإضافة بصيغة مُترجمة فقط. راجع [LICENSE](LICENSE).

## تنبيه
تسجّل الإضافة شاشة جهازك أنت فقط والقناة من بث جهازك أنت. لا تحتوي على قوائم قنوات ولا روابط IPTV ولا مفاتيح.

</div>
