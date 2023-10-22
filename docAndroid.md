# Android App Documentation

+===========================================+

## Daftar Isi

- [Android App Documentation](#android-app-documentation)
  - [Daftar Isi](#daftar-isi)
  - [Webview](#webview)
  - [Back End Java](#back-end-java)
  - [Layout XML](#layout-xml)
  - [Tampilan Webview Rekomendasiin.com pada Android](#tampilan-webview-rekomendasiincom-pada-android)
  - [Struktur Layout Webview](#struktur-layout-webview)

+===========================================+

File ini adalah penjelasan atau langkah dalam proses pembuatan sistem android dari Rekomendasiin.com

## Webview

Webview berfugsi sebagai penghubung front end dari php Rekomendasiin.com yang masih berupa tampilan web atau desktop untuk dapat ditampilkan pada aplikasi android sehingga susunannya rapih dan otomatis disesuaikan pada sistem android.

Kode :

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

Agar webview dapat berjalan kita harus memerlukan akses internet dan harus masukan codingan berupa ```"android.permission.INTERNET"``` pada halaman ```AndroidManifest.xml```untuk meminta izin internet pada file manifest.

## Back End Java

Bahas pemerograman yang kami gunakan pada back end android adalah Java untuk pengolahan mekanisme intent dalam proses activity.

Kode :

```java
public class MainActivity extends AppCompatActivity {
    WebView webview;
    WebSettings webSettings;


    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        webview = findViewById(R.id.webview1);
        webSettings = webview.getSettings();
        webSettings.setJavaScriptEnabled(true);
        webview.setWebViewClient(new WebViewClient());
        webview.loadUrl("https://rekomendasiin.com");
    }
```

Pada File java untuk menambahkan WebView ke aplikasi Adroid di metode onCreate() kami menggunakan kode ```WebView webview;``` & ```super.onCreate(savedInstanceState); setContentView(R.layout activity_main);``` pada WebSettings untuk memberikan akses ke berbagai setelan lainnya kami menggunakan kode ```webSettings = webview.getSettings();
        webSettings.setJavaScriptEnabled(true);```
kode ntuk membuka link yang diklik oleh pengguna kami menggunakan kode ```webview.setWebViewClient(new WebViewClient());``` dan untuk meload URL Rekomendasiin.com kami menggunakan kode ```webview.loadUrl("https://rekomendasiin.com");```

Kode :

```java
public void HOME(View view) {
        webview.loadUrl("https://rekomendasiin.com");
    }

    public void MYCART(View view) {
        webview.loadUrl("https://rekomendasiin.com/belanja");
    }

    public void MYORDER(View view) {
        webview.loadUrl("https://rekomendasiin.com/pesanan_saya");
    }
```

Pada halaman menu webview terdapat tombol bottom navigation ```HOME, MY CART & MY ORDER```. agar dapat berfungsi kami menggunakan kode class ```(View view)``` dan ```loadurl``` di masing-masing tombol agar dapat terlink ke masing-masing halaman sesuai fungsi nama pada pilihan tombol di web Rekomendasiin.com.

Kode :

```java
 @Override
    public void onBackPressed() {
        if (webview.canGoBack()) {
            webview.goBack();
        }
```

Pada kode class ```onBackPressed``` berfungsi agar aplikasi dapat melakukan back press jika kita ingin kembali ke halaman sebeumnya.

## Layout XML

## Tampilan Webview Rekomendasiin.com pada Android

![](./img/web.png){ width=200px }

## Struktur Layout Webview

- Constraintlayout
- Webview
- LinearLayout

Kode :

```xml
<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    xmlns:tools="http://schemas.android.com/tools"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    tools:context=".MainActivity">

    <androidx.constraintlayout.widget.ConstraintLayout
        android:id="@+id/linearLayout4"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:gravity="bottom"
        app:layout_constraintTop_toTopOf="parent">
```

Struktur tampilan layout kami menggunakan ```androidx.constraintlayout.widget.ConstraintLayout``` dan juga ```LinearLayout``` untuk mensupport tampilan web Rekomendasiin.com pada Webview agar dapat kompatibel pada Android.

Kode :

```xml
<WebView
            android:id="@+id/webview1"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:layout_marginBottom="64dp"
            app:layout_constraintBottom_toBottomOf="parent" />
```

pada class Webview kami mengguakan ukuran ```match_parent``` pada layout width & height

Kode :

```xml
<LinearLayout
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:gravity="bottom"
            android:orientation="horizontal">
```

Setelah struktur layout WebView, kami menggunakan LinearLayout untuk mensupport tampilan Button agar dapat tersusun di bottom seperti tamilan bottomnavigation.

1.Kode Button HOME :

```xml
<Button
                android:id="@+id/hm"
                style="@style/Widget.MaterialComponents.Button"
                android:layout_width="match_parent"
                android:layout_height="wrap_content"
                android:layout_weight="1"
                android:background="#FFFFFF"
                android:backgroundTintMode="add"
                android:drawableBottom="@drawable/ic_baseline_home_24"
                android:gravity="center|center_horizontal"
                android:onClick="HOME"
                android:text="@string/home"
                android:textColor="#C30000"
                android:textSize="12sp"
                android:textStyle="bold"
                tools:ignore="UsingOnClickInXml" />
```

Fungsi kode ```android:onClick="HOME"``` agar ketika tombol di klik dapat berpidah Aktivitiy ke halaman ("https://rekomendasiin.com") di web Rekomendasiin.com.

2.Kode Button MYCART :

```xml
<Button
                android:id="@+id/fd"
                style="@style/Widget.MaterialComponents.Button"
                android:layout_width="match_parent"
                android:layout_height="wrap_content"
                android:layout_weight="1"
                android:background="#FFFFFF"
                android:backgroundTintMode="add"
                android:drawableBottom="@drawable/ic_baseline_shopping_cart_24"
                android:gravity="center"
                android:onClick="MYCART"
                android:text="@string/feed"
                android:textColor="#FFC30000"
                android:textSize="12sp"
                android:textStyle="bold"
                tools:ignore="TextContrastCheck,UsingOnClickInXml" />
```

Fungsi kode ```android:onClick="MYCART"``` agar ketika tombol di klik dapat berpidah Aktivitiy ke halaman ("https://rekomendasiin.com/belanja") di web Rekomendasiin.com.

3.Kode Button MYORDER :

```xml
<Button
                android:id="@+id/ord"
                style="@style/Widget.MaterialComponents.Button"
                android:layout_width="match_parent"
                android:layout_height="wrap_content"
                android:layout_weight="1"
                android:background="#FFFFFF"
                android:backgroundTintMode="add"
                android:drawableBottom="@drawable/ic_baseline_payment_24"
                android:onClick="MYORDER"
                android:text="@string/my_order"
                android:textColor="#FFC30000"
                android:textSize="12sp"
                android:textStyle="bold"
                tools:ignore="UsingOnClickInXml" />
```

Fungsi kode ```android:onClick="MYCART"``` agar ketika tombol di klik dapat berpidah Aktivitiy ke halaman ("https://rekomendasiin.com/pesanan_saya") di web Rekomendasiin.com.


\pagebreak