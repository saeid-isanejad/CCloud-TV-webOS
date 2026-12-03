# CCloud TV برای LG webOS

نسخه **1.0.54** | [English](README.md)

[دانلود سورس ZIP](https://github.com/saeid-isanejad/CCloud-TV-webOS/archive/refs/heads/main.zip)

برنامه غیررسمی پخش رسانه با رابط فارسی، انتخاب کیفیت، ادامه تماشا، زیرنویس آنلاین فارسی، جست‌وجو، فیلتر، علاقه‌مندی و پخش خودکار قسمت بعدی. فقط از منابع مجاز استفاده کنید. برنامه هیچ اشتراک یا کلید API ارائه نمی‌کند.

## نصب

1. Node.js و webOS CLI را نصب کنید: `npm install -g @webos-tools/cli`.
2. [Developer Mode](https://webostv.developer.lge.com/develop/getting-started/developer-mode-app) و Key Server را روی تلویزیون فعال کنید.
3. با `ares-setup-device` تلویزیون را با نام Lg، پورت 9922 و کاربر prisoner ثبت کنید.
4. `ares-novacom --device Lg --getkey` و سپس `ares-device-info --device Lg` را اجرا کنید.
5. فایل ZIP را استخراج و `build-and-install.cmd` را اجرا کنید.
6. در تنظیمات برنامه آدرس سرویس مجاز، کلید API شخصی و در صورت نیاز کلید SubDL خود را وارد کنید و مجوز پخش را تأیید کنید.

## محدودیت‌ها

اطلاعات و کیفیت محتوا به منبع وابسته است. فیلترها فقط عناوین بارگذاری‌شده را پوشش می‌دهند. نسخه شخصی روی تلویزیون آزمایش شده، نسخه عمومی بدون کلید هنوز آزمایش نشده است. مشکل HTTPS تلویزیون آزمایشی حل نشده است؛ از سرویس دارای گواهی معتبر استفاده کنید. این برنامه وابسته به LG یا SubDL نیست.

کلیدهای شخصی را منتشر نکنید. بسته دانلود سورس است، نه IPK آماده.
