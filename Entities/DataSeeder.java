package Entities;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

public class DataSeeder {

    public static void seed(SessionFactory sessionFactory) {
        try (Session session = sessionFactory.openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                session.doWork(connection -> {
                    try (Statement st = connection.createStatement()) {

                        try (ResultSet rs = st.executeQuery("SELECT count(*) FROM book")) {
                            rs.next();
                            if (rs.getLong(1) > 0) {
                                System.out.println("Seed skipped: data already exists.");
                                return;
                            }
                        }

                        int n = 0;
                        for (String sql : readStatements()) {
                            n++;
                            try {
                                if (sql.toLowerCase().startsWith("select")) {
                                    st.executeQuery(sql).close();
                                } else {
                                    st.executeUpdate(sql);
                                }
                            } catch (Exception e) {
                                System.err.println("FAILED statement #" + n + ":\n>>>" + sql + "<<<");
                                throw e;
                            }
                        }
                        System.out.println("Database seeded successfully (" + n + " statements).");
                    } catch (Exception e) {
                        throw new RuntimeException(e);
                    }
                });
                tx.commit();
            } catch (RuntimeException e) {
                tx.rollback();
                throw e;
            }
        }
    }

    private static List<String> readStatements() throws Exception {
        InputStream in = DataSeeder.class.getResourceAsStream("/seed.sql");
        if (in == null) {
            throw new IllegalStateException("seed.sql not found on the classpath.");
        }

        StringBuilder sb = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(in, StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String t = line.trim();
                if (t.isEmpty() || t.startsWith("--")
                        || t.equalsIgnoreCase("BEGIN;") || t.equalsIgnoreCase("COMMIT;")) {
                    continue;
                }
                sb.append(line).append('\n');
            }
        }

        List<String> statements = new ArrayList<>();
        for (String part : sb.toString().split(";")) {
            String s = part.trim();
            if (!s.isEmpty()) {
                statements.add(s);
            }
        }
        return statements;
    }
}
