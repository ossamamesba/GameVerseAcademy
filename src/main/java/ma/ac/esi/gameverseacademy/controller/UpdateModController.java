package ma.ac.esi.gameverseacademy.controller;

import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.repository.ModRepository;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/updateMod")
public class UpdateModController extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private final ModRepository modRepository = new ModRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        requireLogin(req, resp);

        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/mods");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            Mod mod = modRepository.getModById(id);
            if (mod == null) {
                resp.sendRedirect(req.getContextPath() + "/mods");
                return;
            }
            req.setAttribute("mod", mod);
            req.getRequestDispatcher("/Views/updateMod.jsp").forward(req, resp);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/mods");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        requireLogin(req, resp);
        req.setCharacterEncoding("UTF-8");

        try {
            int id = Integer.parseInt(req.getParameter("id"));

            Mod mod = new Mod();
            mod.setId(id);
            mod.setTitle(req.getParameter("title"));
            mod.setAuthor(req.getParameter("author"));
            mod.setCategory(req.getParameter("category"));
            mod.setDescription(req.getParameter("description"));
            mod.setGameTarget(req.getParameter("gameTarget"));
            mod.setVersion(req.getParameter("version"));
            mod.setStatus(req.getParameter("status"));

            String priceStr = req.getParameter("price");
            mod.setPrice(priceStr != null && !priceStr.isEmpty() ? Double.parseDouble(priceStr) : 0.0);

            if (mod.getTitle() == null || mod.getTitle().trim().isEmpty()) {
                req.setAttribute("error", "Le titre est obligatoire.");
                req.setAttribute("mod", mod);
                req.getRequestDispatcher("/Views/updateMod.jsp").forward(req, resp);
                return;
            }

            boolean success = modRepository.updateMod(mod);
            if (success) {
                req.getSession().setAttribute("flashSuccess", "Mod mis à jour avec succès !");
                resp.sendRedirect(req.getContextPath() + "/mods");
            } else {
                req.setAttribute("error", "Erreur lors de la mise à jour.");
                req.setAttribute("mod", mod);
                req.getRequestDispatcher("/Views/updateMod.jsp").forward(req, resp);
            }
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/mods");
        }
    }

    private void requireLogin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/index.html");
        }
    }
}
