package postgresql_with_sevrlet.projectsevrlet;

import java.io.*;
import java.sql.*;
import java.util.ArrayList;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import lombok.SneakyThrows;
import org.postgresql.Driver;
import postgresql_with_sevrlet.model.Book;

@WebServlet(name = "helloServlet", urlPatterns = "/guys")
public class HomeSevrlet extends HttpServlet {
    private static final String URL =
            "jdbc:postgresql://localhost:5432/jakarta?currentSchema=jdbc_example";
    private static final String USER = "mirjalol";
    private static final String PASS = "123";

    @SneakyThrows
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
    DriverManager.registerDriver(new Driver());

        ArrayList<Book> books = new ArrayList<>();
        try (Connection connection = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jakarta?currentSchema=jdbc_example",
                "mirjalol",
                "123"

        );
             PreparedStatement preparedStatement = connection.prepareStatement("select *from book order by id desc");
        ) {


            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                books.add(Book.builder()
                        .title(rs.getString("title"))
                        .pages(rs.getInt("pages"))
                        .id(rs.getInt("id"))
                        .build());

            }

            request.setAttribute("books", books);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/home.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException e) {
            throw new ServletException(e);
        }

    }

    public void destroy() {
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    }

}