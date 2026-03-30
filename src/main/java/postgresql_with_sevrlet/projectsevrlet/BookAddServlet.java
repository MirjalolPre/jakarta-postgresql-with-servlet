// file: src/main/java/postgresql_with_sevrlet/projectsevrlet/GuysServlet.java
package postgresql_with_sevrlet.projectsevrlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
@WebServlet(
        name = "BookAddServlet",
        value = "/book/add")
public class BookAddServlet extends HttpServlet {

    private static final String URL =
            "jdbc:postgresql://localhost:5432/jakarta?currentSchema=jdbc_example";
    private static final String USER = "mirjalol";
    private static final String PASS = "123";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/create.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");

        String title = req.getParameter("title");
        String pagesRaw = req.getParameter("pages");

        if (title == null || title.isBlank() || pagesRaw == null || pagesRaw.isBlank()) {
            resp.sendRedirect(req.getContextPath() + "/book/add?err=missing");
            return;
        }

        int pages;
        try {
            pages = Integer.parseInt(pagesRaw);
            if (pages <= 0) throw new NumberFormatException("pages must be positive");
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/book/add?err=pages");
            return;
        }

        try {
            insertBook(title.trim(), pages);
        } catch (SQLException e) {
            throw new ServletException("DB insert failed: " + e.getMessage(), e);
        }
        resp.sendRedirect(req.getContextPath() + "/guys");
    }

    private void insertBook(String title, int pages) throws SQLException {
        String sql = "INSERT INTO book(title, pages) VALUES (?, ?)";
        try (Connection c = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, title);
            ps.setInt(2, pages);
            ps.executeUpdate();
        }
    }
}
