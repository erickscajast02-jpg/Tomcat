<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resumen de Compra</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>
<div class="content">
    <header>
        <h1>Resumen de la Compra</h1>
    </header>

    <section class="seccion">
        <%
            // Obtener parámetros del formulario
            String producto1 = request.getParameter("producto1");
            String producto2 = request.getParameter("producto2");
            String producto3 = request.getParameter("producto3");

            int cantidad1 = Integer.parseInt(request.getParameter("cantidad1"));
            int cantidad2 = Integer.parseInt(request.getParameter("cantidad2"));
            int cantidad3 = Integer.parseInt(request.getParameter("cantidad3"));

            String cedula = request.getParameter("cedula");
            String nombre = request.getParameter("nombre");
            String fecha = request.getParameter("fecha");

            // Calcular subtotales
            double precio1 = Double.parseDouble(producto1);
            double precio2 = Double.parseDouble(producto2);
            double precio3 = Double.parseDouble(producto3);

            double subtotal1 = precio1 * cantidad1;
            double subtotal2 = precio2 * cantidad2;
            double subtotal3 = precio3 * cantidad3;

            double total = subtotal1 + subtotal2 + subtotal3;
        %>

        <h2>Datos del comprador</h2>
        <p><strong>Cédula:</strong> <%= cedula %></p>
        <p><strong>Nombre:</strong> <%= nombre %></p>
        <p><strong>Fecha de compra:</strong> <%= fecha %></p>

        <h2>Detalle de productos</h2>
        <table border="1" width="100%">
            <tr>
                <th>Producto</th>
                <th>Precio Unitario</th>
                <th>Cantidad</th>
                <th>Subtotal</th>
            </tr>
            <tr>
                <td><%= request.getParameter("producto1").equals("12.50") ? "Camiseta" :
                        request.getParameter("producto1").equals("8.75") ? "Gorra" :
                        request.getParameter("producto1").equals("15.00") ? "Pantalón" :
                        request.getParameter("producto1").equals("6.25") ? "Bufanda" : "Zapatos" %></td>
                <td>$<%= precio1 %></td>
                <td><%= cantidad1 %></td>
                <td>$<%= subtotal1 %></td>
            </tr>
            <tr>
                <td><%= request.getParameter("producto2").equals("12.50") ? "Camiseta" :
                        request.getParameter("producto2").equals("8.75") ? "Gorra" :
                        request.getParameter("producto2").equals("15.00") ? "Pantalón" :
                        request.getParameter("producto2").equals("6.25") ? "Bufanda" : "Zapatos" %></td>
                <td>$<%= precio2 %></td>
                <td><%= cantidad2 %></td>
                <td>$<%= subtotal2 %></td>
            </tr>
            <tr>
                <td><%= request.getParameter("producto3").equals("12.50") ? "Camiseta" :
                        request.getParameter("producto3").equals("8.75") ? "Gorra" :
                        request.getParameter("producto3").equals("15.00") ? "Pantalón" :
                        request.getParameter("producto3").equals("6.25") ? "Bufanda" : "Zapatos" %></td>
                <td>$<%= precio3 %></td>
                <td><%= cantidad3 %></td>
                <td>$<%= subtotal3 %></td>
            </tr>
            <tr>
                <td colspan="3" style="text-align:right"><strong>Total:</strong></td>
                <td><strong>$<%= total %></strong></td>
            </tr>
        </table>

        <div class="botones" style="margin-top:20px;">
            <a href="index.html">
                <input type="button" value="Volver a la tienda">
            </a>
        </div>
    </section>

    <footer>
        <p>Tu Tienda de Confianza ©2025 Erick Cajas – 0998932155 – escajas1@espe.edu.ec</p>
    </footer>
</div>
</body>
</html>
