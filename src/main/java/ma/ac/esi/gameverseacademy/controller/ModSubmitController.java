package ma.ac.esi.gameverseacademy.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.service.ModService;
import java.io.IOException;

@WebServlet("/addMod")
public class ModSubmitController extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ModService modService = new ModService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }
        request.getRequestDispatcher("/Views/submitMod.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        String title       = request.getParameter("title");
        String category    = request.getParameter("category");
        String author      = request.getParameter("author");
        String description = request.getParameter("description");
        String gameTarget  = request.getParameter("gameTarget");
        String version     = request.getParameter("version");
        String priceStr    = request.getParameter("price");

        Mod mod = new Mod();
        mod.setTitle(title);
        mod.setCategory(category);
        mod.setAuthor(author);
        mod.setDescription(description);
        mod.setGameTarget(gameTarget);
        mod.setVersion(version);
        mod.setStatus("pending");

        try {
            mod.setPrice(priceStr != null && !priceStr.isEmpty()
                ? Double.parseDouble(priceStr) : 0.0);
        } catch (NumberFormatException e) {
            mod.setPrice(0.0);
        }

        boolean success = modService.submitMod(mod);

        if (success) {
            session.setAttribute("flashSuccess",
                "Mod \"" + title + "\" ajouté avec succès !");
            response.sendRedirect(request.getContextPath() + "/mods");
        } else {
            request.setAttribute("error",
                "Erreur lors de la soumission. Vérifiez les champs.");
            request.getRequestDispatcher("/Views/submitMod.jsp")
                   .forward(request, response);
        }
    }
}