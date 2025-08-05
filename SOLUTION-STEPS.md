# حل مشكلة قاعدة البيانات GameZone

## المشكلة:
```
System.InvalidOperationException: 'An exception has been raised that is likely due to a transient failure. Consider enabling transient error resiliency by adding 'EnableRetryOnFailure' to the 'UseSqlServer' call.'
```

## ✅ الحلول المطبقة:

### 1. تم إصلاح Program.cs
- أضفت `EnableRetryOnFailure` إلى إعدادات Entity Framework
- هذا سيسمح للتطبيق بإعادة المحاولة عند حدوث أخطاء مؤقتة

### 2. تحقق من SQL Server:
1. افتح **Services** (الخدمات):
   - اضغط `Win + R` واكتب `services.msc`
   - ابحث عن **SQL Server (SQLEXPRESS)**
   - تأكد من أنه يعمل (Status: Running)
   - إذا لم يكن يعمل، انقر عليه بزر الماوس الأيمن واختر **Start**

### 3. إنشاء قاعدة البيانات:

#### الطريقة الأولى: من SQL Server Management Studio
1. افتح **SQL Server Management Studio**
2. اتصل بـ `LAPTOP-TVT4RC5T\SQLEXPRESS`
3. انقر بزر الماوس الأيمن على **Databases**
4. اختر **New Database**
5. اكتب اسم قاعدة البيانات: `GameZone`
6. اضغط **OK**

#### الطريقة الثانية: تشغيل ملف SQL
1. في SQL Server Management Studio
2. افتح ملف `create-database.sql`
3. اضغط **Execute** (F5)

#### الطريقة الثالثة: من Visual Studio
1. افتح **Package Manager Console**
2. اكتب: `Update-Database`

### 4. اختبار الاتصال:

#### تشغيل PowerShell Script:
```powershell
.\test-sql-connection.ps1
```

#### تشغيل اختبار قاعدة البيانات:
```bash
cd DatabaseTest
dotnet run
```

#### أو من Visual Studio:
1. اضغط `Ctrl + F5` لتشغيل التطبيق
2. إذا ظهر خطأ، تحقق من:
   - أن SQL Server يعمل
   - أن قاعدة البيانات موجودة
   - أن Windows Authentication يعمل

### 5. إذا استمرت المشكلة:

#### تحقق من إعدادات الاتصال:
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=LAPTOP-TVT4RC5T\\SQLEXPRESS;Database=GameZone;Trusted_Connection=True;TrustServerCertificate=True;MultipleActiveResultSets=true;Connection Timeout=30;"
  }
}
```

#### تحقق من الصلاحيات:
1. تأكد من أن حساب Windows لديه صلاحيات الوصول لقاعدة البيانات
2. في SQL Server Management Studio:
   - انقر بزر الماوس الأيمن على قاعدة البيانات `GameZone`
   - اختر **Properties**
   - اذهب إلى **Permissions**
   - تأكد من وجود صلاحيات كافية

### 6. خطوات إضافية:

#### إذا لم يكن SQL Server مثبتاً:
1. قم بتحميل SQL Server Express من موقع Microsoft
2. أو استخدم LocalDB:
   ```json
   {
     "ConnectionStrings": {
       "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=GameZone;Trusted_Connection=True;TrustServerCertificate=True;"
     }
   }
   ```

#### إذا كنت تريد استخدام LocalDB:
1. قم بتثبيت SQL Server LocalDB
2. غير connection string في `appsettings.json`
3. شغل `Update-Database` من Package Manager Console

## ✅ النتيجة المتوقعة:
بعد تطبيق هذه الحلول، يجب أن يعمل التطبيق بدون أخطاء ويمكنك:
- عرض قائمة الألعاب
- إضافة ألعاب جديدة
- تعديل الألعاب الموجودة
- حذف الألعاب

## 🔧 إذا استمرت المشكلة:
1. أعد تشغيل Visual Studio
2. أعد تشغيل SQL Server
3. تحقق من Windows Event Viewer للأخطاء
4. تأكد من أن .NET 8.0 مثبت 