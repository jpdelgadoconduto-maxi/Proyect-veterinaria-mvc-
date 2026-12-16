<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - Veterinaria Meregildo</title>
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #e2e8f0 0%, #ccfbf1 100%);
            min-height: 100vh;
        }
        .login-wrapper {
            max-width: 850px;
            width: 100%;
            border-radius: 18px;
            overflow: hidden;
            background: #ffffff;
        }
        .carousel-side, .carousel-side .carousel-inner, .carousel-side .carousel-item {
            height: 100%;
            min-height: 430px;
        }
        .carousel-side img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center p-3">

    <div class="card shadow-lg border-0 login-wrapper">
        <div class="row g-0">
            
            
            <div class="col-md-6 d-none d-md-block">
                <div id="carouselFondo" class="carousel slide carousel-fade carousel-side" data-bs-ride="carousel" data-bs-interval="3500">
                    <div class="carousel-inner">
                        <div class="carousel-item active">
                            <img src="${pageContext.request.contextPath}/img/dogs.jpg" alt="Mascota 1">
                        </div>
                        <div class="carousel-item">
                            <img src="${pageContext.request.contextPath}/img/dogs2.jpg" alt="Mascota 2">
                        </div>
                        <div class="carousel-item">
                            <img src="${pageContext.request.contextPath}/img/dogs1.jpg" alt="Mascota 3">
                        </div>
                    </div>
                </div>
            </div>

            <!-- Columna Derecha: Formulario de Login -->
            <div class="col-md-6 d-flex align-items-center p-4 p-lg-5">
                <div class="w-100">
                    <div class="text-center mb-4">
                        <h3 class="text-success fw-bold">🐾 Veterinaria Meregildo</h3>
                        <p class="text-muted small">Inicia sesión para continuar</p>
                    </div>

                    <% String mensaje = (String) request.getAttribute("mensaje"); 
                       if (mensaje != null) { %>
                        <div class="alert alert-danger text-center py-2"><%= mensaje %></div>
                    <% } %>

                    <form action="${pageContext.request.contextPath}/UsuarioServlet" method="post">
                        <input type="hidden" name="accion" value="login">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Usuario</label>
                            <input type="text" name="txtUsuario" class="form-control" placeholder="Ej. admin" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Contraseña</label>
                            <input type="password" name="txtPassword" class="form-control" placeholder="••••••" required>
                        </div>
                        <button type="submit" class="btn btn-success w-100 fw-bold py-2">Ingresar al Sistema</button>
                    </form>
                </div>
            </div>

        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
