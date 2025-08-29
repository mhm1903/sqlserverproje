-- =====================================================
-- SQL ANALİTİK RAPORLAMA PROJESİ
-- 500 Çalışan Verisi Üzerinde Detaylı Analiz
-- SSMS'de Tek Tıkla Çalıştırılabilir
-- =====================================================

USE EmployeeDB;
GO

CREATE TABLE Employees (
	EmployeeID INT PRIMARY KEY IDENTITY(1,1),
	FiscalYear INT,
	PayrollNumber INT,
	AgencyName NVARCHAR(255),
	LastName NVARCHAR(100),
	FirstName NVARCHAR(100),
	MidInit NVARCHAR(10),
	AgencyStartDate DATE,
	WorkLocation NVARCHAR(100),
	TitleDescription NVARCHAR(255),
	LeaveStatus NVARCHAR(50),
	BaseSalary DECIMAL(12,2),
	PayBasis NVARCHAR(50),
	RegularGrossPaid DECIMAL(12,2),
	OTHours DECIMAL(10,2),
	TotalOTPaid DECIMAL(12,2),
	TotalOtherPay DECIMAL(12,2)
);


DECLARE @FirstNames TABLE (Name NVARCHAR(50));
DECLARE @LastNames TABLE (Name NVARCHAR(50));
DECLARE @AgencyNames TABLE (Name NVARCHAR(255));
DECLARE @WorkLocations TABLE (Location NVARCHAR(100));
DECLARE @TitleDescriptions TABLE (Title NVARCHAR(255));
DECLARE @PayBasis TABLE (Basis NVARCHAR(50));
DECLARE @LeaveStatus TABLE (Status NVARCHAR(50));


INSERT INTO @FirstNames (Name) VALUES
(N'Ahmet'), (N'Ayşe'), (N'Mehmet'), (N'Fatma'), (N'Ali'), (N'Zeynep'), (N'Mustafa'), (N'Emine'), (N'Murat'), (N'Selin'),
(N'Burak'), (N'Derya'), (N'Kerem'), (N'Ebru'), (N'Berk'), (N'Gül'), (N'Serkan'), (N'Neslihan'), (N'Canan'), (N'Cem'),
(N'Deniz'), (N'Efe'), (N'Esra'), (N'Fatih'), (N'Gizem'), (N'Hakan'), (N'İrem'), (N'Koray'), (N'Leyla'), (N'Merve'),
(N'Okan'), (N'Pınar'), (N'Rıza'), (N'Seda'), (N'Umut'), (N'Vildan'), (N'Yasin'), (N'Zehra'), (N'Yusuf'), (N'Aslı'),
(N'Bora'), (N'Elif'), (N'Gökhan'), (N'İlknur'), (N'Kaan'), (N'Kübra'), (N'Oğuz'), (N'Özlem'), (N'Ceyda'), (N'Ercan'),
(N'Gamze'), (N'Hüseyin'), (N'İsmail'), (N'Jülide'), (N'Kadir'), (N'Melek'), (N'Nazan'), (N'Ozan'), (N'Pelin'), (N'Recep'),
(N'Şeyda'), (N'Tuğçe'), (N'Volkan'), (N'Yağmur'), (N'Zeki'), (N'Sıla'), (N'Caner'), (N'Büşra'), (N'Çağatay'), (N'Defne');


INSERT INTO @LastNames (Name) VALUES
(N'Yılmaz'), (N'Kaya'), (N'Demir'), (N'Çelik'), (N'Arslan'), (N'Koç'), (N'Can'), (N'Aydın'), (N'Öztürk'), (N'Şahin'),
(N'Erdem'), (N'Güneş'), (N'Aksoy'), (N'Demirel'), (N'Yıldız'), (N'Kurt'), (N'Sarı'), (N'Polat'), (N'Karaca'), (N'Ulusoy'),
(N'Çoban'), (N'Duran'), (N'Erdoğan'), (N'Fırat'), (N'Gökçe'), (N'Işık'), (N'Kara'), (N'Mutlu'), (N'Oktay'), (N'Özdemir'),
(N'Turan'), (N'Uslu'), (N'Varol'), (N'Yıldırım'), (N'Toprak'), (N'Taş'), (N'Bulut'), (N'Demirci'), (N'Kılıç'), (N'Bayrak'),
(N'Çakır'), (N'Şimşek'), (N'Demirtaş'), (N'Esen'), (N'Keskin'), (N'Sönmez'), (N'Doğan'), (N'Türk'), (N'Akın'), (N'Uzun'),
(N'Kaplan'), (N'Özçelik'), (N'Çetin'), (N'Çakar'), (N'Parlak'), (N'Ergen'), (N'Albayrak'), (N'Gündoğdu'), (N'Kahraman'), (N'Özer');


INSERT INTO @AgencyNames (Name) VALUES
(N'Eğitim Bakanlığı'), (N'Sağlık Bakanlığı'), (N'Emniyet Genel Müdürlüğü'), (N'Ulaştırma Bakanlığı'), (N'Adalet Bakanlığı'),
(N'Tarım ve Orman Bakanlığı'), (N'Dışişleri Bakanlığı'), (N'Milli Savunma Bakanlığı'), (N'Aile ve Sosyal Hizmetler Bakanlığı'),
(N'Çevre, Şehircilik ve İklim Değişikliği Bakanlığı');


INSERT INTO @WorkLocations (Location) VALUES
(N'Ankara'), (N'İstanbul'), (N'İzmir'), (N'Bursa'), (N'Adana'), (N'Gaziantep'), (N'Konya'), (N'Antalya'), (N'Kayseri'), (N'Trabzon');


INSERT INTO @TitleDescriptions (Title) VALUES
(N'Yazılım Mühendisi'), (N'Veri Analisti'), (N'Proje Yöneticisi'), (N'İnsan Kaynakları Uzmanı'), (N'Finans Sorumlusu'),
(N'Pazarlama Müdürü'), (N'Sistem Yöneticisi'), (N'Müşteri İlişkileri Uzmanı'), (N'Halkla İlişkiler Sorumlusu'), (N'Grafik Tasarımcı'),
(N'Muhasebe Uzmanı'), (N'Satış Danışmanı'), (N'İdari Asistan'), (N'Bilişim Teknolojileri Uzmanı'), (N'Hukuk Müşaviri'),
(N'Kalite Kontrol Uzmanı'), (N'Lojistik Yöneticisi'), (N'Üretim Sorumlusu'), (N'İş Geliştirme Uzmanı'), (N'Çevre Mühendisi'),
(N'Ressam'), (N'Tesisatçı'), (N'Elektrik Mühendisi'), (N'Endüstriyel Tasarımcı'), (N'Sekreter'), (N'Mimar'), (N'İnşaat Mühendisi');


INSERT INTO @PayBasis (Basis) VALUES (N'Yıllık'), (N'Aylık'), (N'Saatlik');
INSERT INTO @LeaveStatus (Status) VALUES (N'Aktif'), (N'İzinli'), (N'Çalışma Durumu Değişti'), (N'Emekli');



DECLARE @i INT = 1;
WHILE @i <= 500
BEGIN
    INSERT INTO EmployeeDB.dbo.Employees (
        FiscalYear, PayrollNumber, AgencyName, LastName, FirstName, MidInit,
        AgencyStartDate, WorkLocation, TitleDescription, LeaveStatus,
        BaseSalary, PayBasis, RegularGrossPaid, OTHours, TotalOTPaid, TotalOtherPay
    )
    SELECT
        2024,
        1000 + @i,
        (SELECT TOP 1 Name FROM @AgencyNames ORDER BY NEWID()),
        (SELECT TOP 1 Name FROM @LastNames ORDER BY NEWID()),
        (SELECT TOP 1 Name FROM @FirstNames ORDER BY NEWID()),
        CASE WHEN @i % 5 = 0 THEN NULL ELSE CHAR(65 + (@i % 26)) END,
        DATEADD(day, -@i * 10, GETDATE()),
        (SELECT TOP 1 Location FROM @WorkLocations ORDER BY NEWID()),
        (SELECT TOP 1 Title FROM @TitleDescriptions ORDER BY NEWID()),
        (SELECT TOP 1 Status FROM @LeaveStatus ORDER BY NEWID()),
        FLOOR(RAND(CHECKSUM(NEWID())) * 40001) + 40000,
        (SELECT TOP 1 Basis FROM @PayBasis ORDER BY NEWID()),
        (FLOOR(RAND(CHECKSUM(NEWID())) * 40001) + 40000) * 0.95,
        FLOOR(RAND(CHECKSUM(NEWID())) * 20),
        FLOOR(RAND(CHECKSUM(NEWID())) * 501),
        FLOOR(RAND(CHECKSUM(NEWID())) * 201);
    SET @i = @i + 1;
END;


SELECT COUNT(*) AS ToplamCalisanSayisi
FROM EmployeeDB.dbo.Employees;

SELECT
    EmployeeID,
    FiscalYear,
    PayrollNumber,
    AgencyName,
    LastName,
    FirstName,
    MidInit,
    AgencyStartDate,
    WorkLocation,
    TitleDescription,
    LeaveStatus,
    BaseSalary,
    PayBasis,
    RegularGrossPaid,
    OTHours,
    TotalOTPaid,
    TotalOtherPay
FROM
    EmployeeDB.dbo.Employees;

-- =====================================================
-- 1️⃣ TOPLAM ÇALIŞAN VE ORTALAMA DEĞERLER
-- =====================================================
USE EmployeeDB;
GO

GO
PRINT '1️ Toplam Çalışan ve Ortalama Değerler';
SELECT COUNT(*) AS ToplamCalisan FROM Employees;
SELECT 
    AVG(BaseSalary) AS OrtalamaMaas,
    AVG(TotalOTPaid) AS OrtalamaFazlaMesai,
    AVG(TotalOtherPay) AS OrtalamaEkOdeme
FROM Employees;
GO

-- =====================================================
-- 2️ AJANS BAZLI AYRINTILI MAAŞ ANALİZİ
-- =====================================================
USE EmployeeDB;
GO
PRINT '2️⃣ Ajans Bazlı Ayrıntılı Maaş Analizi';
SELECT 
    AgencyName,
    COUNT(*) AS CalisanSayisi,
    AVG(BaseSalary) AS OrtalamaMaas,
    MIN(BaseSalary) AS EnDusukMaas,
    MAX(BaseSalary) AS EnYuksekMaas,
    SUM(TotalOTPaid) AS ToplamFazlaMesai,
    AVG(TotalOTPaid) AS OrtalamaFazlaMesai
FROM Employees
GROUP BY AgencyName
ORDER BY ToplamFazlaMesai DESC;
GO

-- =====================================================
-- 3️⃣ POZİSYON BAZLI ANALİZ
-- =====================================================
USE EmployeeDB;
GO
PRINT '3️⃣ Pozisyon Bazlı Ayrıntılı Rapor';
SELECT 
    TitleDescription AS Pozisyon,
    COUNT(*) AS CalisanSayisi,
    MIN(BaseSalary) AS EnDusukMaas,
    MAX(BaseSalary) AS EnYuksekMaas,
    AVG(BaseSalary) AS OrtalamaMaas,
    SUM(TotalOTPaid) AS ToplamFazlaMesai,
    AVG(TotalOtherPay) AS OrtalamaEkOdeme
FROM Employees
GROUP BY TitleDescription
ORDER BY OrtalamaMaas DESC;
GO

-- =====================================================
-- 4️⃣ MAAŞ ARALIKLARI (AJANS BAZLI)
-- =====================================================
USE EmployeeDB;
GO
PRINT '4️ Maaş Aralıklarına Göre Dağılım (Ajans Bazlı)';
SELECT 
    AgencyName,
    CASE 
        WHEN BaseSalary < 50000 THEN '<50K'
        WHEN BaseSalary BETWEEN 50000 AND 69999 THEN '50-70K'
        WHEN BaseSalary BETWEEN 70000 AND 89999 THEN '70-90K'
        ELSE '90K+'
    END AS MaasAraligi,
    COUNT(*) AS CalisanSayisi
FROM Employees
GROUP BY AgencyName,
    CASE 
        WHEN BaseSalary < 50000 THEN '<50K'
        WHEN BaseSalary BETWEEN 50000 AND 69999 THEN '50-70K'
        WHEN BaseSalary BETWEEN 70000 AND 89999 THEN '70-90K'
        ELSE '90K+'
    END
ORDER BY AgencyName, MaasAraligi;
GO


-- =====================================================
-- 5️ EN ÇOK FARKLI POZİSYONDA ÇALIŞANLAR
-- =====================================================
USE EmployeeDB;
GO
PRINT '5️⃣ En Çok Farklı Pozisyonda Çalışanlar';
SELECT FirstName + ' ' + LastName AS Calisan, COUNT(DISTINCT TitleDescription) AS FarkliPozisyonSayisi
FROM Employees
GROUP BY FirstName, LastName
HAVING COUNT(DISTINCT TitleDescription) > 1
ORDER BY FarkliPozisyonSayisi DESC;
GO

-- =====================================================
-- 6️ EN FAZLA OVERTIME YAPAN ÇALIŞANLAR
-- =====================================================
USE EmployeeDB;
GO
PRINT '6️⃣ En Fazla Overtime Yapan Çalışanlar';
SELECT TOP 10
    FirstName + ' ' + LastName AS Calisan,
    WorkLocation,
    TitleDescription,
    OTHours,
    TotalOTPaid
FROM Employees
ORDER BY TotalOTPaid DESC;
GO

-- =====================================================
-- 7️ LEAVESTATUS BAZLI ANALİZ
-- =====================================================
USE EmployeeDB;
GO
PRINT '7️⃣ LeaveStatus Bazlı Analiz';
SELECT 
    LeaveStatus,
    COUNT(*) AS CalisanSayisi,
    AVG(BaseSalary) AS OrtalamaMaas,
    SUM(TotalOtherPay + TotalOTPaid) AS ToplamEkOdeme
FROM Employees
GROUP BY LeaveStatus;
GO

-- =====================================================
-- 8️ KIDEM BAZLI ANALİZ
-- =====================================================
USE EmployeeDB;
GO
PRINT '8️⃣ Kıdem Bazlı Analiz (Başlangıç Tarihine Göre)';
SELECT 
    DATEDIFF(year, AgencyStartDate, GETDATE()) AS KidemYili,
    COUNT(*) AS CalisanSayisi,
    AVG(BaseSalary) AS OrtalamaMaas,
    SUM(TotalOTPaid) AS ToplamFazlaMesai,
    SUM(TotalOtherPay) AS ToplamEkOdeme
FROM Employees
GROUP BY DATEDIFF(year, AgencyStartDate, GETDATE())
ORDER BY KidemYili DESC;
GO

-- =====================================================
-- 9️ LOKASYON BAZLI MAAŞ VE FAZLA MESAİ
-- =====================================================
USE EmployeeDB;
GO
PRINT '9️⃣ Lokasyon Bazlı Maaş ve Fazla Mesai';
SELECT 
    WorkLocation,
    COUNT(*) AS CalisanSayisi,
    AVG(BaseSalary) AS OrtalamaMaas,
    SUM(TotalOTPaid) AS ToplamFazlaMesai
FROM Employees
GROUP BY WorkLocation
ORDER BY ToplamFazlaMesai DESC;
GO

-- =====================================================
-- 10️ TOP 5 YÜKSEK VE DÜŞÜK MAAŞLI ÇALIŞANLAR
-- =====================================================
USE EmployeeDB;
GO
PRINT '🔝 Top 5 Yüksek Maaşlı Çalışanlar';
SELECT TOP 5 FirstName + ' ' + LastName AS Calisan, BaseSalary
FROM Employees
ORDER BY BaseSalary DESC;
GO

USE EmployeeDB;
GO
PRINT '🔻 Top 5 Düşük Maaşlı Çalışanlar';
SELECT TOP 5 FirstName + ' ' + LastName AS Calisan, BaseSalary
FROM Employees
ORDER BY BaseSalary ASC;
GO

-- =====================================================
-- 11️ EKSTRA: TOPLAM KAZANÇ SIRALAMASI
-- =====================================================
USE EmployeeDB;
GO
PRINT '11️⃣ Ortalama Fazla Mesai ve Ek Ödeme Sıralaması';
SELECT 
    FirstName + ' ' + LastName AS Calisan,
    TotalOTPaid,
    TotalOtherPay,
    (TotalOTPaid + TotalOtherPay) AS ToplamKazanc
FROM Employees
ORDER BY ToplamKazanc DESC;
GO

