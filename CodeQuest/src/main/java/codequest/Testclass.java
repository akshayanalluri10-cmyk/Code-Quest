
package codequest;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.sql.SQLException;

public class Testclass {

    public static void main(String[] args) {

        try (Connection con =
                DataBaseConnection.getConnection()) {

            System.out.println(
                "Database connected successfully!"
            );

            DatabaseMetaData meta =
                con.getMetaData();

            String[] tables = {
                "users",
                "admins",
                "missions",
                "mission_submissions"
            };

            for (String table : tables) {

                try (ResultSet rs = meta.getTables(
                        con.getCatalog(),
                        null,
                        table,
                        new String[]{"TABLE"})) {

                    if (rs.next()) {
                        System.out.println(
                            table + " table exists"
                        );
                    } else {
                        System.out.println(
                            table + " table missing"
                        );
                    }
                }
            }

        } catch (SQLException e) {
            System.out.println(
                "Database connection failed!"
            );
            e.printStackTrace();
        }
    }
}
