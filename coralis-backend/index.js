const express = require('express');
const mysql = require('mysql2/promise');
const bcrypt = require('bcrypt');
const cors = require('cors');

const app = express();
app.use(express.json());
app.use(cors());

const pool = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: '123456', 
    database: 'coralis_db',
    waitForConnections: true,
    connectionLimit: 10
});

// --- REGISTER (Hanya Email & Password) ---
app.post('/register', async (req, res) => {
    try {
        const email = req.body.email ? req.body.email.trim().toLowerCase() : null;
        const { password } = req.body; 

        console.log(`\n[REGISTER] Mencoba daftar: "${email}"`);

        if (!email || !password) {
            return res.status(400).json({ success: false, message: "Email dan Password wajib diisi!" });
        }

        // 1. Cek duplikasi email
        const [existing] = await pool.query("SELECT * FROM users WHERE LOWER(email) = ?", [email]);
        if (existing.length > 0) {
            console.log("❌ Gagal: Email sudah terdaftar.");
            return res.status(400).json({ success: false, message: "Email sudah digunakan" });
        }

        // 2. Hash password
        const hashedPassword = await bcrypt.hash(password, 10);

        // 3. Simpan (Hanya kolom email & password)
        const [result] = await pool.query(
            "INSERT INTO users (email, password) VALUES (?, ?)",
            [email, hashedPassword]
        );

        if (result.affectedRows > 0) {
            console.log("✅ Register Berhasil!");
            return res.status(201).json({ success: true, message: "Registrasi Berhasil" });
        }

    } catch (err) {
        console.error("🔥 Error Register:", err.message);
        res.status(500).json({ success: false, message: err.message });
    }
});

// --- STEP 1: FORGOT PASSWORD ---
app.post('/forgot_password', async (req, res) => {
    try {
        const email = req.body.email ? req.body.email.trim().toLowerCase() : null;
        console.log(`\n[STEP 1] Cek Email: "${email}"`);
        if (!email) return res.status(400).json({ success: false, message: "Email kosong" });

        const [rows] = await pool.query("SELECT * FROM users WHERE LOWER(email) = ?", [email]);
        if (rows.length > 0) {
            return res.status(200).json({ success: true, message: "Email ditemukan" });
        } else {
            return res.status(404).json({ success: false, message: "Email tidak terdaftar" });
        }
    } catch (err) { res.status(500).json({ success: false, message: err.message }); }
});

// --- STEP 2: RESET PASSWORD ---
app.post('/reset_password', async (req, res) => {
    try {
        const email = req.body.email ? req.body.email.trim().toLowerCase() : null;
        const { newPassword } = req.body;
        console.log(`\n[STEP 2] Reset Password: "${email}"`);

        const hashedPassword = await bcrypt.hash(newPassword, 10);
        const [result] = await pool.query("UPDATE users SET password = ? WHERE LOWER(email) = ?", [hashedPassword, email]);

        if (result.affectedRows > 0) return res.status(200).json({ success: true });
        else return res.status(404).json({ success: false });
    } catch (err) { res.status(500).json({ success: false, message: err.message }); }
});

// --- LOGIN ---
app.post('/login', async (req, res) => {
    try {
        const email = req.body.email ? req.body.email.trim().toLowerCase() : null;
        const { password } = req.body;
        console.log(`\n[LOGIN] Attempt: "${email}"`);

        const [rows] = await pool.query("SELECT * FROM users WHERE LOWER(email) = ?", [email]);
        if (rows.length === 0) return res.status(401).json({ success: false, message: "User tidak ditemukan" });

        const isMatch = await bcrypt.compare(password, rows[0].password);
        if (isMatch) {
            console.log("✅ Login Berhasil!");
            return res.status(200).json({ success: true });
        } else {
            console.log("❌ Login Gagal: Password salah");
            return res.status(401).json({ success: false, message: "Password salah!" });
        }
    } catch (err) { res.status(500).json({ success: false, message: err.message }); }
});

app.listen(3000, '0.0.0.0', () => {
    console.log("🚀 Server jalan di port 3000");
});