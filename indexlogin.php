<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Halaman Login dan Daftar</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            width: 100%;
            max-width: 400px;
            background: white;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }
        h1 {
            text-align: center;
            margin-bottom: 20px;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            margin-bottom: 5px;
            font-weight: bold;
        }
        .input-group {
            position: relative;
            margin-bottom: 15px;
        }
        input {
            width: 95%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .toggle-password {
            position: absolute;
            top: 50%;
            right: 10px;
            transform: translateY(-50%);
            background: none;
            border: none;
            cursor: pointer;
        }
        .toggle-password img {
            width: 20px;
            height: 20px;
        }
        button {
            padding: 10px;
            font-size: 16px;
            color: white;
            background-color: #007bff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        .switch {
            text-align: center;
            margin-top: 10px;
        }
        .switch a {
            color: #007bff;
            text-decoration: none;
        }
        .switch a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container" id="login-form">
        <h1>Login</h1>
        <form action="login.php" method="POST">
            <label for="email">Email</label>
            <input type="email" name="email" id="email" placeholder="Masukkan email Anda" required>
            <br>
            <label for="password">Password</label>
            <div class="input-group">
                <input type="password" name="password" id="password" placeholder="Masukkan password Anda" required>
                <button type="button" class="toggle-password" onclick="togglePassword('password')">
                    <img src="eye-icon.png" alt="Lihat Password" id="icon-password">
                </button>
            </div>

            <button type="submit">Login</button>
        </form>
        <div class="switch">
            <p>Belum punya akun? <a href="#" onclick="switchToRegister()">Daftar</a></p>
        </div>
    </div>

    <div class="container" id="register-form" style="display: none;">
        <h1>Daftar</h1>
        <form action="register.php" method="POST">
            <label for="name">Nama Lengkap</label>
            <input type="text" name="name" id="name" placeholder="Masukkan nama Anda" required>
            <br>
            <label for="email">Email</label>
            <input type="email" name="email" id="email-register" placeholder="Masukkan email Anda" required>
            <br>
            <label for="password">Password</label>
            <div class="input-group">
                <input type="password" name="password" id="password-register" placeholder="Masukkan password Anda" required>
                <button type="button" class="toggle-password" onclick="togglePassword('password-register')">
                    <img src="eye-icon.png" alt="Lihat Password" id="icon-password-register">
                </button>
            </div>

            <button type="submit" >Daftar</button>
        </form>
        <div class="switch">
            <p>Sudah punya akun? <a href="#" onclick="switchToLogin()">Login</a></p>
        </div>
    </div>

    <script>
        function switchToRegister() {
            document.getElementById('login-form').style.display = 'none';
            document.getElementById('register-form').style.display = 'block';
        }

        function switchToLogin() {
            document.getElementById('register-form').style.display = 'none';
            document.getElementById('login-form').style.display = 'block';
        }

        function togglePassword(inputId) {
            const input = document.getElementById(inputId);
            const icon = document.getElementById(`icon-${inputId}`);
            if (input.type === 'password') {
                input.type = 'text';
                icon.src = 'eye-icon-open.png'; // Ganti dengan ikon mata terbuka
            } else {
                input.type = 'password';
                icon.src = 'eye-icon.png'; // Ganti dengan ikon mata tertutup
            }
        }
    </script>
</body>
</html>
