package com.foodiehub.util;

/**
 * HtmlUtil class
 * --------------
 * What it does: Safely escapes special HTML characters before printing text in JSP.
 * Why it is needed: Prevents broken HTML layout or script injection if a user types
 *                   characters like <, >, &, or " inside names, notes, or addresses.
 */
public class HtmlUtil {

    public static String escape(String text) {
        if (text == null) {
            return "";
        }

        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#39;");
    }

    // Returns a safe image src path so local images like "images/pizza.png"
    // and full URLs like "https://..." both display correctly.
    public static String safeImageUrl(String contextPath, String imageUrl) {
        if (imageUrl == null || imageUrl.trim().isEmpty()) {
            return contextPath + "/images/default-food.svg";
        }
        String trimmed = imageUrl.trim();
        if (trimmed.startsWith("http://") || trimmed.startsWith("https://")) {
            return escape(trimmed);
        }
        if (trimmed.startsWith("/")) {
            return contextPath + escape(trimmed);
        }
        return contextPath + "/" + escape(trimmed);
    }
}
