<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AnimeVerse | Not Found</title>
</head>
<body>
    <h1>Anime Not Found</h1>

    <p>
        <c:out value="${message}"/>
    </p>

    <a href="${pageContext.request.contextPath}/animes">
        Return to Anime List
    </a>
</body>
</html>