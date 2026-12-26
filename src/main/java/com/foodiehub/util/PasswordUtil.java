package com.foodiehub.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * PasswordUtil class
 * ------------------
 * What it does: Converts a plain password into a SHA-256 hex hash string.
 * Why it is needed: So we never store raw user passwords directly in MySQL.
 * Note: Uses Java's built-in MessageDigest (no extra external library needed).
 */
public class PasswordUtil {

    // Converts plain text like "admin123" into a 64-character SHA-256 hex string
    public static String hashPassword(String plainPassword) {
        if (plainPassword == null) {
            return "";
        }

        try {
            // Get Java's built-in SHA-256 hashing tool
            MessageDigest digest = MessageDigest.getInstance("SHA-256");

            // Convert password bytes into hashed bytes
            byte[] hashBytes = digest.digest(plainPassword.getBytes(StandardCharsets.UTF_8));

            // Convert each byte into 2 hexadecimal characters
            StringBuilder hexText = new StringBuilder();
            for (byte b : hashBytes) {
                hexText.append(String.format("%02x", b));
            }
            return hexText.toString();

        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 algorithm not available.", e);
        }
    }
}
