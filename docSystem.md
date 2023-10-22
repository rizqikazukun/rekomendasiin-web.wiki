# System Documentation

+===========================================+

## Daftar Isi

- [System Documentation](#system-documentation)
  - [Daftar Isi](#daftar-isi)
  - [System Requirements (Client)](#system-requirements-client)
  - [PC atau MAC](#pc-atau-mac)
  - [Mobile App](#mobile-app)
  - [System Requirements (Server)](#system-requirements-server)
  - [1. Kebutuhan Hardware](#1-kebutuhan-hardware)
    - [Spesifikasi minimum server](#spesifikasi-minimum-server)
    - [Spesifikasi yang direkomendasikan](#spesifikasi-yang-direkomendasikan)
  - [2. Kebutuhan Software](#2-kebutuhan-software)
    - [Apache MOD (Dependency)](#apache-mod-dependency)
    - [PHP MOD (Dependency)](#php-mod-dependency)
    - [Web Framework (Dependency)](#web-framework-dependency)
  - [System Architecture (Web)](#system-architecture-web)
  - [System Architecture (Webview Android)](#system-architecture-webview-android)
  - [DSS Algorithm Code On Rekomendasiin.com](#dss-algorithm-code-on-rekomendasiincom)
  - [Tahap 1 Mendeklarasikan Bobot](#tahap-1-mendeklarasikan-bobot)
  - [Tahap 2 Parsing database kedalam Array](#tahap-2-parsing-database-kedalam-array)
  - [Tahap 2.1 Mendeklarasikan Kriteria dari alternatif yang ada](#tahap-21-mendeklarasikan-kriteria-dari-alternatif-yang-ada)
  - [Tahap 2.2 Mengkategorikan Kriteria dari alternatif yang ada kedalam sebuah Cost atau Benefit](#tahap-22-mengkategorikan-kriteria-dari-alternatif-yang-ada-kedalam-sebuah-cost-atau-benefit)
  - [Tahap 3 melakukan Normalisasi](#tahap-3-melakukan-normalisasi)
  - [Tahap 4 melakukan Perhitungan pembobotan](#tahap-4-melakukan-perhitungan-pembobotan)
  - [Tahap 4.1 melakukan Perangkaian pembobotan](#tahap-41-melakukan-perangkaian-pembobotan)
  - [Tambahan](#tambahan)

+===========================================+

## System Requirements (Client)

Rekomendasiin.com adalah aplikasi web yang mana menggunakan server yang berada dicloud, maka dapat resource yang dibutuhkan untuk menjalankan aplikasi tidaklah memakan banyak resource.

## PC atau MAC

spesifikasi minimum untuk menjalankan bisa dilihat di situs external <https://www.mozilla.org/en-US/firefox/91.0.2/system-requirements/>
  
## Mobile App

- Android Lolipop 5.1
- Cpu 1 core
- Ram 512 mb
- Storage < 100 mb
- Dengan Mobile Browser terbaru
- Atau WebView Sistem Android terbaru <https://play.google.com/store/apps/details?id=com.google.android.webview&hl=in&gl=US>

## System Requirements (Server)

Rekomendasiin.com adalah aplikasi web yang mana menggunakan server yang berada dicloud, bisa menggunakan VPS, Dedicated, ataupun Shared Hosting.

## 1. Kebutuhan Hardware
  
### Spesifikasi minimum server

- CPU : 1 vCPU
- RAM : 512 MB
- STORAGE : 10 GB

### Spesifikasi yang direkomendasikan

- CPU : 4 vCPU
- RAM : 4096 MB
- STORAGE : 60 GB

## 2. Kebutuhan Software

- Web Server : Apache 2.4
- Database Server : Mysql 5.7 - 8 / MariaDB /  Relational Database yang lain
- PHP 7.4

### Apache MOD (Dependency)

- rewrite engine

### PHP MOD (Dependency)

- php-intl

### Web Framework (Dependency)

- Codeigniter 3  
- Bootstrap 4
- SB admin 3

## System Architecture (Web)

Rekomendasii.com menggunakan arsitektur monolitik dimana seuah sistem akan diletakan kedalam sebuah satu server besar secara keseluruhan. Dibawah ini adalah diagram dari arsitektur sistem rekomendasiin.com.  

![](./img/systemArch.png ){ width=100px }

## System Architecture (Webview Android)

lebih lanjut bisa kunjungin <https://developer.android.com/guide/webapps>

## DSS Algorithm Code On Rekomendasiin.com

Untuk melakukan perekomendasian kami menggunakan algoritma sistim pendukung keputusan dengan metode simple additive weighting (SAW). kami tidak akan menyampaikan secara detail menyeluruh tentang kode kami, karena kami menggunakan komponen opensource yang sourcenya dapat dengan mudah didapatkan melalui internet, namun dibawah ini adalah sebagian kecil yang penting dari kode kami supaya sistem ini dapat berjalan.

![](./img/Algorithm.png){ width=400px }

Sesuai dengan konsep simple additive weighting (SAW) kami membagi kode kedalam 4 tahap. berikut ini akan kami jelaskan detailnya.

Pendahuluan  
Request Metodh yang digunakan adalah GET. ini adalah penting agar saat proses dilakukan nanti dapat melakukan refresh tanpa melakukan resubmit form perekomendasian, lebih lanjut akan di jelaskan di kode utuh diakhir dokumentasi kode.  
  
Kode :

```php
    if ($_SERVER["REQUEST_METHOD"] == "GET") {
        $bobotSawHP = $_GET['sawKriteriaHP'];
        $hargaBasic = $_GET['rangeHarga'];
        $banyakHasil = $_GET['banyakBarang'];
    }
```

## Tahap 1 Mendeklarasikan Bobot  

Mendeklarasikan Bobot dengan menggunakan switch case. dengan menggunakan metodh GET yang akan diparsing kedalam variable di php dengan syntax ```$bobotSawHP = $_GET['sawKriteriaHP'];``` dan bisa tidak memilih akan meredirect kedalam halaman error.

```php
    switch ($bobotSawHP) {
        case "Gaming":
            $bobotHarga = 0.500;
            $bobotSoc = 0.200;
            $bobotRam = 0.125;
            $bobotRom = 0.050;
            $bobotKamera = 0.025;
            $bobotBattre = 0.100;
            break;
        case "Fotografi":
            $bobotHarga = 0.500;
            $bobotSoc = 0.050;
            $bobotRam = 0.050;
            $bobotRom = 0.125;
            $bobotKamera = 0.175;
            $bobotBattre = 0.100;
            break;
        default:
            redirect("error_null_kriteria");
    }
```

## Tahap 2 Parsing database kedalam Array

Selanjutnya halaman akan mendapatkan database yang ada didalam array. Dengan mysql query ```SELECT * FROM barang WHERE harga BETWEEN $min_harga AND $max_harga ORDER BY harga desc LIMIT $banyakHasil```. Dari query tesebyt akan memilih semua yang ada pada tabel barang dimana ```$min_harga```, ```$max_harga```, ```$banyakHasil```  didapatkan dari metodh GET yang telah dijelaskan diawal dokumentasi kode ini yang mana akan dimasukan kedalam array ```$dbBarang = array();```. mungkin kami tidak akan menjelaskan secara detail karena kodenya sudah cukup jelas dan dapat ditemukan pada halaman dokumentasi Database MySql & PHP.

```php
    $conn = mysqli_connect("namaHost", "username", "password", "namaTable");
    if (mysqli_connect_errno()) {
        echo "Failed to connect to MySQL: " . mysqli_connect_error();
        exit();
    }

    // Sorting by range harga
    $min_harga = $hargaBasic - 500000;
    $max_harga = $hargaBasic + 250000;
    $sql = "SELECT * FROM barang WHERE harga BETWEEN $min_harga AND $max_harga ORDER BY harga desc LIMIT $banyakHasil;";
    $result = mysqli_query($conn, $sql);

    $dbBarang = array();
    while ($row = mysqli_fetch_assoc($result)) {
        $dbBarang[] = $row;
    }
```

## Tahap 2.1 Mendeklarasikan Kriteria dari alternatif yang ada  

Mendeklarasikan setiap keiteria dari setiap kriteria (Spesifikasi Barang) dari setiap alternatif (Barang) yang ada dari Database yang telah dimasukan dedalam array diatas.
  
kode :

```php
    $listIdBarang = array_column($dbBarang, 'id_barang');
    $listBarang = array_column($dbBarang, 'nama_barang');
    $listHarga = array_column($dbBarang, 'harga');
    $listSoc = array_column($dbBarang, 'soc');
    $listRam = array_column($dbBarang, 'ram');
    $listRom = array_column($dbBarang, 'rom');
    $listKamera = array_column($dbBarang, 'kamera');
    $listBattre = array_column($dbBarang, 'battre');
    $listGambar = array_column($dbBarang, 'gambar');
```

## Tahap 2.2 Mengkategorikan Kriteria dari alternatif yang ada kedalam sebuah Cost atau Benefit  

```php
    $cekBarangAdaApaEnggak = count($listBarang);

    if ($cekBarangAdaApaEnggak == 0) {
        redirect("tes/error_null_barang");
    } else {
        $minHargaCost = min($listHarga);
        $maxSocBenefit = max($listSoc);
        $maxRamBenefit = max($listRam);
        $maxRomBenefit = max($listRom);
        $maxKameraBenefit = max($listKamera);
        $maxBattreBenefit = max($listBattre);
    }
```

## Tahap 3 melakukan Normalisasi

Lebih lanjut baca di rumus SPK SAW.  

kode :

```php
    $normalisasiHarga = array();
    foreach ($listHarga as $dummyHarga) {
        $normalisasiHarga[] = $minHargaCost / $dummyHarga;
    }
    $normalisasiSoc = array();
    foreach ($listSoc as $dummySoc) {
        $normalisasiSoc[] = $dummySoc / $maxSocBenefit;
    }
    $normalisasiRam = array();
    foreach ($listRam as $dummyRam) {
        $normalisasiRam[] = $dummyRam / $maxRamBenefit;
    }
    $normalisasiRom = array();
    foreach ($listRom as $dummyRom) {
        $normalisasiRom[] = $dummyRom / $maxRomBenefit;
    }
    $normalisasiBattre = array();
    foreach ($listBattre as $dummyBattre) {
        $normalisasiBattre[] = $dummyBattre / $maxBattreBenefit;
    }
    $normalisasiKamera = array();
    foreach ($listKamera as $dummyKamera) {
        $normalisasiKamera[] = $dummyKamera / $maxKameraBenefit;
    }
```

## Tahap 4 melakukan Perhitungan pembobotan

Lebih lanjut baca di rumus SPK SAW.  

kode :

```php
    $pembobotanHarga = array();
    foreach ($normalisasiHarga as $nDummyHarga) {
        $pembobotanHarga[] = $nDummyHarga * $bobotHarga;
        return $pembobotanHarga
    }
    $pembobotanSoc = array();
    foreach ($normalisasiSoc as $nDummySoc) {
        $pembobotanSoc[] = $nDummySoc * $bobotSoc;
    }
    $pembobotanRam = array();
    foreach ($normalisasiRam as $nDummyRam) {
        $pembobotanRam[] = $nDummyRam * $bobotRam;
    }
    $pembobotanRom = array();
    foreach ($normalisasiRom as $nDummyRom) {
        $pembobotanRom[] = $nDummyRom * $bobotRom;
    }
    $pembobotanKamera = array();
    foreach ($normalisasiKamera as $nDummyKamera) {
        $pembobotanKamera[] = $nDummyKamera * $bobotKamera;
    }
    $pembobotanBattre = array();
    foreach ($normalisasiBattre as $nDummyBattre) {
        $pembobotanBattre[] = $nDummyBattre * $bobotBattre;
    }
```

## Tahap 4.1 melakukan Perangkaian pembobotan

Lebih lanjut baca di rumus SPK SAW.  

kode :

```php
    $pointSPK = array();
    for ($n = 0; $n < count($listBarang); $n++) {
        $pointSPK[] =
            $pembobotanHarga[$n]
            + $pembobotanSoc[$n]
            + $pembobotanRam[$n]
            + $pembobotanRom[$n]
            + $pembobotanKamera[$n]
            + $pembobotanBattre[$n];
    }
```

## Tambahan

ini adalah fungsi yang digunakan untuk mengurutkan point spk dari yang terbesar hingga yang terkecil. Digunakan pada front end aplikasi.

```javascript
 function myFunction() {
            var sort_by_name = function(a, b) {
                a = a.textContent.toLowerCase();
                b = b.textContent.toLowerCase();
                if (a > b) {
                    return -1;
                } else if (a < b) {
                    return 1;
                } else {
                    // a must be equal to b
                    return 0;
                }
            }
            var bigList = document.getElementById('Area');
            var list = [];
            list = document.getElementsByClassName("singleItem");
            var arr = [].slice.call(list);
            console.log(arr);

            function sortTheHellOutOfIt() {
                arr.sort(sort_by_name);
            };
            sortTheHellOutOfIt();
            console.log(arr);
            bigList.innerHTML = "";
            console.log(arr[1]);

            function loop() {
                for (i = 0; i < arr.length; i++) {
                    bigList.append(arr[i]);
                }
            }
            loop();
            /* bigList.html(arr); */
        }
```

\pagebreak
