
package codequest;

import java.security.MessageDigest;
import java.util.Base64;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class Password {

    public static boolean verifyPassword(
            String password,
            String storedHash) {

        if (password == null || storedHash == null) {
            return false;
        }

        PBEKeySpec spec = null;

        try {
            String[] parts;

            // Student registration format
            if (storedHash.startsWith("pbkdf2:")) {
                parts = storedHash.split(":", -1);

                if (parts.length != 4 ||
                    !parts[0].equals("pbkdf2")) {
                    return false;
                }

            // Existing admin format
            } else if (storedHash.startsWith("pbkdf2_sha256$")) {
                parts = storedHash.split("\\$", -1);

                if (parts.length != 4 ||
                    !parts[0].equals("pbkdf2_sha256")) {
                    return false;
                }

            } else {
                return false;
            }

            int iterations = Integer.parseInt(parts[1]);

            if (iterations < 100000 ||
                iterations > 2000000) {
                return false;
            }

            byte[] salt =
                Base64.getDecoder().decode(parts[2]);

            byte[] expectedHash =
                Base64.getDecoder().decode(parts[3]);

            if (salt.length != 16 ||
                expectedHash.length != 32) {
                return false;
            }

            spec = new PBEKeySpec(
                password.toCharArray(),
                salt,
                iterations,
                expectedHash.length * 8
            );

            byte[] actualHash =
                SecretKeyFactory
                    .getInstance("PBKDF2WithHmacSHA256")
                    .generateSecret(spec)
                    .getEncoded();

            return MessageDigest.isEqual(
                expectedHash,
                actualHash
            );

        } catch (Exception e) {
            return false;

        } finally {
            if (spec != null) {
                spec.clearPassword();
            }
        }
    }
}
