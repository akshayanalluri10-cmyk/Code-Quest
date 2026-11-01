
package codequest;

import java.security.SecureRandom;
import java.util.Base64;
import java.util.Arrays;
import java.util.Scanner;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class AdminPasswordGenerator {

    public static void main(String[] args) throws Exception {

        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter new admin password: ");
        char[] password = scanner.nextLine().toCharArray();

        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);

        PBEKeySpec spec = new PBEKeySpec(
            password, salt, 600000, 256
        );

        byte[] hash;

        try {
            SecretKeyFactory factory =
                SecretKeyFactory.getInstance(
                    "PBKDF2WithHmacSHA256"
                );

            hash = factory.generateSecret(spec).getEncoded();
        } finally {
            spec.clearPassword();
            Arrays.fill(password, '\0');
        }

        String storedHash =
            "pbkdf2_sha256$600000$" +
            Base64.getEncoder().encodeToString(salt) +
            "$" +
            Base64.getEncoder().encodeToString(hash);

        System.out.println("\nCopy this password hash:");
        System.out.println(storedHash);

        scanner.close();
    }
}
