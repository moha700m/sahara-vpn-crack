# Sahara VPN 1.7.93 — Crack + Mod Menu
### كراك ساهارا في بي إن — كل الميزات مجانية + منيو يعمل بدون كراش

<a id="ar"></a>
## 🇸🇦 بالعربي

نسخة معدّلة من **Sahara VPN 1.7.93** (Flutter/iOS) تكون **مكرّكة بالكامل**:
كل الميزات المدفوعة مفتوحة ومجانية، مع **منيو (زر ⚙ ثابت)** يعمل بدون تعليق وبدون كراش.

### ما الذي تم إصلاحه؟
| المشكلة | الحل |
|---|---|
| التطبيق يكرش عند الإقلاع | `ldid -S` كان يجرّد الـentitlements → توقيع بـplist كامل (`-S<file> -M`) |
| منيو معلّق / لا يظهر | بانر 6 ثوانٍ ثم **زر ⚙ ثابت** يُعاد تثبيته فوق النافذة تلقائياً |
| كراش عند الضغط على المنيو | `connectedScenes` هي `NSSet` لا `NSArray` (`allObjects`) + كل نداءات ObjC داخل `@try/@catch` |
| كراش في لوحة مبنية يدوياً | استُبدلت بـ`UIAlertController` الأصلي (أكثر استقراراً) |
| المنيو يختفي عند التنقل | مؤقّت تثبيت كل ثانيتين (`pin_button`) |
| زر لا يستجيب (unrecognized selector) | كائن هدف يُنشأ وقت التشغيل (`objc_allocateClassPair`) + فحص `class_respondsToSelector` + بديل `UIAction` |

### التثبيت
1. نزّل `SaharaVPN_1.7.93_crack_v7.ipa` من صفحة **Releases**.
2. ثبّته بـ TrollStore / Esign / Sideloadly.
3. افتح التطبيق: يظهر بانر «تم التكريك بواسطتي agentsii» ثم زر ⚙ أعلى اليمين.
4. اضغط ⚙ → **تفعيل المميز** / **إيقاف** / **إغلاق**.

> التفعيل مكتوب في `NSUserDefaults` (المفتاح `premium_*` والنسخة `flutter.premium_*`) + app-group، ويُعاد كتابته عند كل إقلاع، لذلك يبقى مكرّكاً حتى لو أعدت تشغيل التطبيق.

### طريقة البناء (Linux)
```bash
# 1) بناء المود
clang -x objective-c -dynamiclib mod7.m -o modmenu.dylib \
  -target arm64-apple-ios16.0 -fblocks -fobjc-exceptions -fexceptions \
  -isysroot / -nostdlib \
  -Wl,-install_name,@executable_path/Frameworks/modmenu.dylib \
  -Wl,-undefined,dynamic_lookup \
  -Wl,-platform_version,ios,16.0,16.0 \
  -fuse-ld=/usr/bin/ld64.lld-14

# 2) التوقيع
ldid -S modmenu.dylib
ldid -S entitlements/Runner.entitlements Payload/Runner.app/Runner

# 3) CodeResources
python3 cr.py Payload/Runner.app

# 4) zip → ipa
```
### ترقيع المميز (App.framework/App)
ثلاث إزاحات — كل واحدة `c0 82 00 91` تصبح `c0 c2 00 91`:
```
0xd661c
0xd62d0
0xd6330
```
(تعني `add x0, x22, #0x20` → `#0x30`، ويُفحص الناتج بـ `tbnz w0, #4`)

### بنية الملف
```
mod7.m                      # مصدر المود (prefs + UI)
cr.py                       # مولّد CodeResources
entitlements/Runner.entitlements
README.md
```

---

## 🇬🇧 English
Modified **Sahara VPN 1.7.93** for iOS: all premium features unlocked for free, plus a stable floating **⚙ mod menu** (banner → gear button → `UIAlertController`). Every Objective-C call is wrapped in `@try/@catch` so a bad selector can never crash the app; the scene API is handled as `NSSet`; the button is re-pinned to the key window every 2 s.

Premium state is persisted in `NSUserDefaults` (`premium_*` + `flutter.premium_*`) and the app-group, and rewritten on every launch.

Install the IPA from **Releases** using TrollStore / Esign / Sideloadly.

### Credits
Crack + mod menu: **agentsii**
