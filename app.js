const express = require("express");
const session = require("express-session");
const baglanti = require("./db");

const app = express();

app.use(express.urlencoded({ extended: true }));
app.use(express.json());

app.use(express.static("public"));

app.use(
  session({
    secret: "251109009",
    resave: false,
    saveUninitialized: false,
  }),
);

app.get("/", (req, res) => {
  res.sendFile(__dirname + "/public/index.html");
});

// Hocam burada kullanıcının kayıt olmasını sağladım

app.post("/kayit", (req, res) => {
  const { kullanici_adi, email, sifre } = req.body;

  const sql =
    "INSERT INTO `251109009_kullanicilar` (ad_soyad,email,sifre) VALUES (?,?,?)";

  baglanti.query(sql, [kullanici_adi, email, sifre], (hata, sonuc) => {
    if (hata) {
      console.log(hata);
      return res.send("Kayıt başarısız");
    }

    res.redirect("/giris.html");
  });
});
app.listen(3000, () => {
  console.log("Sunucu çalışıyor");
});

// Hocam burada kullanıcı giriş kontrolünü yaptım

app.post("/giris", (req, res) => {
  const { email, sifre } = req.body;

  const sql =
    "SELECT * FROM `251109009_kullanicilar` WHERE email = ? AND sifre = ?";

  baglanti.query(sql, [email, sifre], (hata, sonuc) => {
    if (hata) {
      console.log(hata);
      return res.send("Hata oluştu");
    }

    if (sonuc.length > 0) {
      req.session.kullanici = sonuc[0];

      res.redirect("/admin");
    } else {
      res.send("Hatalı giriş");
    }
  });
});

// Hocam burada giriş yapmayan kullanıcıları engelleyeceğim

function loginKontrol(req, res, next) {
  if (req.session.kullanici) {
    next();
  } else {
    res.send("Bu sayfaya giriş yapmalısınız");
  }
}

// Hocam burada sadece giriş yapan kişinin admin sayfasına girmesini sağlıyorum

app.get("/admin", (req, res) => {
  if (!req.session.kullanici) {
    return res.send("Önce giriş yapmalısınız");
  }

  res.sendFile(require("path").join(__dirname, "public", "admin.html"));
});

// Hocam burada veritabanına yeni haber ekliyorum

app.post("/haber-ekle", (req, res) => {
  const { baslik, ozet, kategori_id } = req.body;

  const sql =
    "INSERT INTO `251109009_haberler` (baslik, ozet, kategori_id) VALUES (?,?,?)";

  baglanti.query(sql, [baslik, ozet, kategori_id], (hata, sonuc) => {
    if (hata) {
      console.log(hata);
      return res.send("Haber eklenemedi");
    }

    res.redirect("/admin");
  });
});

app.get("/haberler", (req, res) => {
  const sql = `
    SELECT h.*, k.kategori_adi 
    FROM 251109009_haberler h
    JOIN 251109009_kategoriler k
    ON h.kategori_id = k.id
    `;

  baglanti.query(sql, (hata, sonuc) => {
    if (hata) {
      console.log(hata);
      return res.send("Hata");
    }

    res.json(sonuc);
  });
});

app.post("/haber-sil", (req, res) => {
  const { id } = req.body;

  const sql = "DELETE FROM 251109009_haberler WHERE id = ?";

  baglanti.query(sql, [id], (hata, sonuc) => {
    if (hata) {
      console.log(hata);
      return res.send("Silinemedi");
    }

    res.redirect("/admin");
  });
});

app.get("/logout", (req, res) => {
  req.session.destroy(() => {
    res.redirect("/giris.html");
  });
});
