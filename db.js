const mysql = require("mysql2");

const baglanti = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "gedik123",
  database: "teknoloji_haberleri_251109009",
});

baglanti.connect((hata) => {
  if (hata) {
    console.log(hata);
  } else {
    console.log("MySQL Bağlandı");
  }
});

module.exports = baglanti;
