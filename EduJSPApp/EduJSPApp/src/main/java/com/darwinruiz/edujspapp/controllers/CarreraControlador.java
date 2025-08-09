package com.darwinruiz.edujspapp.controllers;

import com.darwinruiz.edujspapp.models.Carrera;
import com.darwinruiz.edujspapp.services.CarreraService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Arrays;

@WebServlet("/CarreraControlador")
public class CarreraControlador extends HttpServlet {

    private CarreraService servicio = new CarreraService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion") != null ? request.getParameter("accion") : "listar";

        switch (accion) {
            case "nuevo":
                // Mostrar formulario vacío para nueva carrera
                request.setAttribute("vista", "/views/carreras/formulario.jsp");
                request.getRequestDispatcher("/templates/plantilla.jsp").forward(request, response);
                break;

            case "editar":
                String idParam = request.getParameter("id");
                if (idParam == null) {
                    response.sendRedirect("CarreraControlador?accion=listar");
                    return;
                }

                int idEditar;
                try {
                    idEditar = Integer.parseInt(idParam);
                } catch (NumberFormatException e) {
                    response.sendRedirect("CarreraControlador?accion=listar");
                    return;
                }

                Carrera carreraEditar = servicio.buscarPorId(idEditar);
                if (carreraEditar == null) {
                    response.sendRedirect("CarreraControlador?accion=listar");
                    return;
                }

                request.setAttribute("carrera", carreraEditar);
                request.setAttribute("vista", "/views/carreras/formulario.jsp");
                request.getRequestDispatcher("/templates/plantilla.jsp").forward(request, response);
                break;

            case "eliminar":
                String idEliminarParam = request.getParameter("id");
                if (idEliminarParam != null) {
                    try {
                        int idEliminar = Integer.parseInt(idEliminarParam);
                        servicio.eliminar(idEliminar);
                    } catch (NumberFormatException e) {
                        // Manejar error si quieres
                    }
                }
                response.sendRedirect("CarreraControlador?accion=listar");
                break;

            default:
                // Evitar caché para que no muestre datos antiguos al retroceder
                response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
                response.setHeader("Pragma", "no-cache");
                response.setDateHeader("Expires", 0);

                request.setAttribute("listaCarreras", servicio.listar());
                request.setAttribute("vista", "/views/carreras/listado.jsp");
                request.getRequestDispatcher("/templates/plantilla.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");

        String nombre = request.getParameter("nombre");
        String codigo = request.getParameter("codigo");
        String facultad = request.getParameter("facultad");
        String nivel = request.getParameter("nivel");
        String[] modalidadesArray = request.getParameterValues("modalidades");
        boolean estadoActiva = request.getParameter("estadoActiva") != null;
        String descripcion = request.getParameter("descripcion");

        if (id == null || id.isEmpty()) {
            // Agregar nueva carrera
            Carrera nuevaCarrera = new Carrera(nombre, codigo, facultad, nivel,
                    modalidadesArray != null ? Arrays.asList(modalidadesArray) : null,
                    estadoActiva, descripcion);
            servicio.agregar(nuevaCarrera);
        } else {
            // Actualizar carrera existente
            Carrera carreraExistente = servicio.buscarPorId(Integer.parseInt(id));
            if (carreraExistente != null) {
                carreraExistente.setNombre(nombre);
                carreraExistente.setCodigo(codigo);
                carreraExistente.setFacultad(facultad);
                carreraExistente.setNivel(nivel);
                carreraExistente.setModalidades(modalidadesArray != null ? Arrays.asList(modalidadesArray) : null);
                carreraExistente.setEstadoActiva(estadoActiva);
                carreraExistente.setDescripcion(descripcion);
                servicio.actualizar(carreraExistente);
            }
        }

        response.sendRedirect("CarreraControlador?accion=listar");
    }
}




