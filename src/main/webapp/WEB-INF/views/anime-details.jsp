<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AnimeVerse | Anime Details</title>
</head>
<body>
    <h1><c:out value="${anime.title}"/></h1>

    <p>
        <strong>ID:</strong>
        <c:out value="${anime.id}"/>
    </p>

    <p>
        <strong>Genre:</strong>
        <c:out value="${anime.genre}"/>
    </p>

    <p>
        <strong>Release Year:</strong>
        <c:out value="${anime.releaseYear}"/>
    </p>

    <p>
        <strong>Synopsis:</strong>
        <c:out value="${anime.synopsis}"/>
    </p>

    <a href="${pageContext.request.contextPath}/animes">
        Back to Anime List
    </a>
</body>
</html>