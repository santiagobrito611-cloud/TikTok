<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Login</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <style>
    * {
      box-sizing: border-box;
      font-family: Arial, Helvetica, sans-serif;
    }

    body {
      margin: 0;
      min-height: 100vh;
      background: #000;
      color: #fff;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .login-box {
      width: 100%;
      max-width: 380px;
      padding: 28px;
      background: #121212;
      border-radius: 14px;
    }

    .title {
      text-align: center;
      font-size: 22px;
      font-weight: bold;
      margin-bottom: 22px;
    }

    .input-group {
      margin-bottom: 14px;
    }

    .input-group input {
      width: 100%;
      padding: 12px;
      background: #1f1f1f;
      border: none;
      border-radius: 6px;
      color: #fff;
      font-size: 14px;
    }

    .input-group input::placeholder {
      color: #aaa;
    }

    .login-btn {
      width: 100%;
      padding: 12px;
      background: #ff2d55;
      border: none;
      border-radius: 6px;
      color: #fff;
      font-weight: bold;
      cursor: pointer;
      margin-top: 10px;
    }

    .divider {
      height: 1px;
      background: #2a2a2a;
      margin: 22px 0;
    }

    .section-title {
      font-size: 14px;
      color: #bbb;
      margin-bottom: 10px;
    }

    .webhook-info {
      font-size: 12px;
      color: #888;
      margin-top: 6px;
    }
  </style>
</head>

<body>

  <div class="login-box">
    <div class="title">Iniciar sesión</div>

    <div class="input-group">
      <input type="text" placeholder="Usuario o correo">
    </div>

    <div class="input-group">
      <input type="password" placeholder="Contraseña">
    </div>

    <button class="login-btn">Entrar</button>

    <div class="divider"></div>

    <!-- Sección Webhook -->
    <div class="section-title">Configuración opcional</div>

    <div class="input-group">
      <input type="url" placeholder="Webhook de Discord (opcional)">
    </div>

    <div class="webhook-info">
      Este campo es solo para configuración.  
      No se envía información automáticamente.
    </div>
  </div>

</body>
</html>
