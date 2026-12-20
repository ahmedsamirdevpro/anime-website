<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AnimeVerse | Home</title>
</head>
<body>
    <h1>Welcome to AnimeVerse</h1>
    <p>Discover anime, explore stories, and find your next favorite.</p>

    <nav>
        <a href="${pageContext.request.contextPath}/">Home</a> |
        <a href="${pageContext.request.contextPath}/animes">Anime List</a> |
        <a href="${pageContext.request.contextPath}/about">About Us</a>
    </nav>

    <h2>Featured Anime</h2>

    <ul>
        <c:forEach items="${featuredAnimes}" var="anime">
            <li>
                <c:url var="detailsUrl" value="/animes/${anime.id}"/>
                <a href="${detailsUrl}">
                    <c:out value="${anime.title}"/>
                </a>
            </li>
        </c:forEach>
    </ul>
</body>
</html>