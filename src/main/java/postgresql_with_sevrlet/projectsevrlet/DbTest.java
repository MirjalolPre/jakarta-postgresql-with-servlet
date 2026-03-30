package postgresql_with_sevrlet.projectsevrlet;

import postgresql_with_sevrlet.model.Book;

import java.sql.*;
import java.util.ArrayList;

public class DbTest {
    private static final String URL =
            "jdbc:postgresql://localhost:5432/jakarta?currentSchema=jdbc_example";
    private static final String USER = "mirjalol";
    private static final String PASS = "123";
    public static void main(String[] args) throws SQLException {
        ArrayList<Book> books = new ArrayList<>();
        System.out.println("Connecting to database...");
        Connection connection = connectWithRetry(URL, USER, PASS);
        System.out.println("Connected to database...");
        PreparedStatement preparedStatement = connection.prepareStatement("select *from book");
        System.out.println("Executing query...");
        ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                books.add(Book.builder()
                        .title(rs.getString("title"))
                        .pages(rs.getInt("pages"))
                        .id(rs.getInt("id"))
                        .build());
            }
        System.out.println("Done!");

        books.forEach(System.out::println);
    }
    private static Connection connectWithRetry(String url, String user, String pass) throws SQLException {
        while (true) {
            try {
                Connection c = DriverManager.getConnection(url, user, pass);
                System.out.println("Connected to DB");
                return c;
            } catch (SQLException e) {
                System.err.println("Connection failed " + e.getMessage());
                sleepSilently(1500);
            }
        }
    }
    private static void sleepSilently(long millis) {
        try {
            Thread.sleep(millis);
        } catch (InterruptedException ignored) {
            Thread.currentThread().interrupt();
        }
    }
}
