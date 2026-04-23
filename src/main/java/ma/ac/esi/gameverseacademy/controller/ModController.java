package ma.ac.esi.gameverseacademy.controller;

import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.repository.ModRepository;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/mods")
public class ModController extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private final ModRepository modRepository = new ModRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/index.html");
            return;
        }

        String keyword  = req.getParameter("q");
        String category = req.getParameter("cat");
        String status   = req.getParameter("status");

        List<Mod> mods;
        if (keyword != null && !keyword.trim().isEmpty()) {
            mods = modRepository.searchMods(keyword.trim());
        } else if (category != null && !category.trim().isEmpty()) {
            mods = modRepository.getModsByCategory(category.trim());
        } else if (status != null && !status.trim().isEmpty()) {
            mods = modRepository.getModsByStatus(status.trim());
        } else {
            mods = modRepository.getAllMods();
        }

        req.setAttribute("mods", mods);
        req.setAttribute("totalMods", modRepository.countMods());
        req.getRequestDispatcher("/Views/mods.jsp").forward(req, resp);
    }
}


