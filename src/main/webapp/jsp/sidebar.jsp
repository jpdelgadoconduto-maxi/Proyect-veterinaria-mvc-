<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="modelo.Usuario" %>
<%
    Usuario uSide = (Usuario) session.getAttribute("usuarioLogueado");
    if (uSide == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    String paginaActual = request.getRequestURI();
%>
<style>
    body { background-color: #f4f7f5; font-family: 'Segoe UI', sans-serif; margin: 0; }
    .sidebar { position: fixed; top: 0; left: 0; width: 250px; height: 100vh; background-color: #198754 !important; color: #ffffff; display: flex; flex-direction: column; z-index: 1000; }
    .sidebar-brand { padding: 1.4rem; font-size: 1.2rem; font-weight: 700; color: #ffffff; text-decoration: none; border-bottom: 1px solid rgba(255,255,255,0.2); }
    .sidebar-menu { padding: 1rem 0.75rem; flex-grow: 1; }
    .sidebar-link { display: block; padding: 0.75rem 1rem; color: #ffffff; text-decoration: none; border-radius: 8px; margin-bottom: 6px; font-weight: 500; transition: background 0.2s; }
    .sidebar-link:hover, .sidebar-link.active { background-color: rgba(255,255,255,0.22); color: #ffffff; }
    .sidebar-footer { padding: 1rem; border-top: 1px solid rgba(255,255,255,0.2); }
    .main-content { margin-left: 250px; padding: 2rem; }
</style>

<div class="sidebar shadow">
    <a href="${pageContext.request.contextPath}/jsp/principal.jsp" class="sidebar-brand">🐾 Veterinaria Meregildo</a>

    <div class="sidebar-menu">
        <a href="${pageContext.request.contextPath}/jsp/principal.jsp" class="sidebar-link <%= paginaActual.contains("principal") ? "active" : "" %>">📅 Inicio / Agenda</a>

        <small class="text-uppercase text-white-50 px-3 mt-3 mb-1 d-block" style="font-size: 0.7rem;">Atención Clínica</small>
        <a href="${pageContext.request.contextPath}/ClienteServlet?accion=listar" class="sidebar-link <%= paginaActual.contains("cliente") ? "active" : "" %>">👥 Clientes Pet</a>
        <a href="${pageContext.request.contextPath}/MascotaServlet?accion=listar" class="sidebar-link <%= paginaActual.contains("mascota") ? "active" : "" %>">🐶 Mascotas IN</a>
        <a href="${pageContext.request.contextPath}/CitaServlet?accion=listar" class="sidebar-link <%= paginaActual.contains("cita") ? "active" : "" %>">🩺 Citas Médicas</a>

              <small class="text-uppercase text-white-50 px-3 mt-3 mb-1 d-block" style="font-size: 0.7rem;">Tienda y Caja</small>
        <a href="${pageContext.request.contextPath}/VentaServlet?accion=listar" class="sidebar-link <%= paginaActual.contains("productoventas") ? "active" : "" %>">📦 Productos / Ventas</a>

        <% if ("Administrador".equalsIgnoreCase(uSide.getRol())) { %>
            <a href="${pageContext.request.contextPath}/VentaServlet?accion=reportes" class="sidebar-link <%= paginaActual.contains("reporte") ? "active" : "" %>">📊 Reportes</a>
            <a href="${pageContext.request.contextPath}/VentaServlet?accion=inventario" class="sidebar-link <%= paginaActual.contains("inventario") ? "active" : "" %>">📋 Inventario / Precios</a>
        <% } %>
      
        
    </div>

    <div class="sidebar-footer d-flex justify-content-between align-items-center">
        <div>
            <div class="fw-bold small"><%= uSide.getUsername() %></div>
            <span class="badge bg-info text-dark"><%= uSide.getRol() %></span>
        </div>
        <a href="${pageContext.request.contextPath}/UsuarioServlet?accion=cerrar" class="btn btn-outline-light btn-sm">Salir</a>
    </div>
</div>
