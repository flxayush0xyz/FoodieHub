<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- Redirect visitors from root URL directly to HomeServlet (/home) --%>
<% response.sendRedirect(request.getContextPath() + "/home"); %>
