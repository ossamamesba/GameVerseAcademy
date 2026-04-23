package ma.ac.esi.gameverseacademy.controller;

import ma.ac.esi.gameverseacademy.repository.ModRepository;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/deleteMod")
public class DeleteModController extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private final ModRepository modRepository = new ModRepository();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/index.html");
            return;
        }

        String idParam = req.getParameter("id");
        if (idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                boolean deleted = modRepository.deleteMod(id);
                if (deleted) {
                    session.setAttribute("flashSuccess", "Mod supprimé avec succès.");
                } else {
                    session.setAttribute("flashError", "Impossible de supprimer ce mod.");
                }
            } catch (NumberFormatException e) {
                session.setAttribute("flashError", "ID invalide.");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/mods");
    }
}