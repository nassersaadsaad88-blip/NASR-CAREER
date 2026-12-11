# بناء APK — NASR CAREER

المتطلبات: Node.js LTS، Android Studio، Android SDK، JDK 17، اتصال إنترنت.
```bash
npm install
npx cap add android
npx cap sync android
npx cap open android
```
في Android Studio انتظر Gradle Sync ثم اختر:
Build > Build Bundle(s) / APK(s) > Build APK(s)

ملف Debug غالباً:
`android/app/build/outputs/apk/debug/app-debug.apk`

للنشر يلزم بناء Release وتوقيعه بمفتاح خاص. لا تشارك مفتاح التوقيع أو كلمته.
