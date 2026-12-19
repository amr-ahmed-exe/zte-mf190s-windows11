# ZTE MF190S (Etisalat USB Modem) on Windows 10 / 11 x64

تشغيل فلاشة الإنترنت القديمة **ZTE MF190S** (فلاشة اتصالات / Etisalat USB Modem) وبرنامجها على **Windows 10 و Windows 11 (64-bit)**.

*English version below.*

---

## المشكلة

الفلاشة دي معمولة لـ Windows XP / 7. لما تركّبها في Windows 11:

- بتظهر كـ **CD-ROM** بس (`USB\VID_19D2&PID_0154` أو `PID_2000`)، وما بتتحولش لوضع المودم.
- الدرايفرات اللي جوّه الـ CD قديمة، ومش بتتسطّب على نسخ Windows 64-bit الحديثة.
- البرنامج بيجيب معاه نسخ قديمة بتاعة Windows XP من `gdiplus.dll` و `msado15.dll`، ودول بيبوّظوا تشغيله على Windows 11.

## الحل

- **درايفرات ZTE x64 موقّعة** (إصدار 2011–2012) في فولدر `Drivers_x64`: `massfilter`, `zteusbmodem`, `zteusbdiag`, `zteusbnmea`, `zteusbccid`.
- **`Install_Drivers.bat`**: بيطلب صلاحيات Administrator لوحده، ويسطّب الدرايفرات بـ `pnputil`، ويعمل restart للفلاشة عشان تتحول من وضع CD-ROM لوضع المودم (`PID_0155`). ولو فضلت CD-ROM بيشغّل `ResetCDROM.exe`، وفي الآخر يكتب النتيجة في `install_log.txt`.
- **`Run_Etisalat_Modem.bat`**: بيقفل أي نسخة شغالة من البرنامج، ويتأكد إن الفلاشة مش في وضع CD-ROM، وبعدين يفتح البرنامج.
- اتشالت نسخ الـ DLL القديمة بتاعة XP من فولدر البرنامج، عشان يستخدم النسخ اللي في Windows نفسه.

## الاستخدام

1. نزّل ملف الـ zip من صفحة **[Releases](../../releases)** وفكّه في أي مكان.
2. ركّب الفلاشة في الجهاز.
3. دوس دبل كليك على **`Install_Drivers.bat`** ووافق على طلب صلاحيات Administrator.
4. لو ظهرلك `ZTE Modem Device` أو `PID_0155` يبقى كله تمام. ولو لسه ظاهر `PID_0154`، شيل الفلاشة وركّبها تاني مرة واحدة.
   - لو Windows طلب Restart بعد تسطيب `massfilter`، اعمل Restart.
5. بعد كده شغّل البرنامج دايماً من **`Run_Etisalat_Modem.bat`**.

> الخطوات من 1 لـ 4 بتتعمل مرة واحدة بس.

## المتطلبات

- Windows 10 / 11 **64-bit**
- فلاشة ZTE MF190S

## ملاحظات

- البرنامج والدرايفرات ملك **ZTE** و **Etisalat**، وموجودين هنا بس عشان اللي عنده الفلاشة يقدر يشغّلها. السكريبتات والشرح هما الشغل الأصلي في الريبو ده.
- الاستخدام على مسؤوليتك.

## الرخصة

السكريبتات والشرح متاحين تحت رخصة [MIT](LICENSE). الرخصة دي ما بتشملش برنامج ZTE / Etisalat ولا الدرايفرات.

---

## English

Run the old **ZTE MF190S** USB modem (Etisalat USB Modem) and its dashboard software on **Windows 10 / 11 x64**.

### The problem

On modern Windows the stick stays in **CD-ROM mode** (`USB\VID_19D2&PID_0154` / `PID_2000`) and never switches to modem mode. The drivers on its virtual CD don't install on current 64-bit Windows, and the app ships Windows XP copies of `gdiplus.dll` and `msado15.dll` that break it on Windows 11.

### The fix

- Signed **ZTE x64 drivers** (2011–2012) in `Drivers_x64`.
- **`Install_Drivers.bat`**: self-elevates, installs the drivers with `pnputil`, restarts the device so `massfilter` switches it to modem mode (`PID_0155`), falls back to `ResetCDROM.exe`, and writes `install_log.txt`.
- **`Run_Etisalat_Modem.bat`**: makes sure the stick isn't in CD-ROM mode, then starts the app.
- The bundled XP-era DLLs were removed so the app uses the Windows system copies.

### Usage

1. Download the zip from **[Releases](../../releases)** and extract it.
2. Plug in the modem.
3. Run **`Install_Drivers.bat`** and accept the Administrator prompt.
4. If you see `ZTE Modem Device` / `PID_0155`, you're done. If it still shows `PID_0154`, unplug and replug the stick once. Reboot if Windows asks.
5. From then on, start the app with **`Run_Etisalat_Modem.bat`**.

### Disclaimer

The modem software and drivers belong to ZTE and Etisalat and are included only so owners of this device can use it. The scripts and documentation are the original work in this repository. Use at your own risk.

### License

The scripts and documentation are released under the [MIT License](LICENSE). The ZTE / Etisalat software and drivers are not covered by it.
