<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AnimeVerse | Anime List</title>
</head>
<body>
    <h1>Anime Catalog</h1>

    <nav>
        <a href="${pageContext.request.contextPath}/">Home</a> |
        <a href="${pageContext.request.contextPath}/about">About Us</a>
    </nav>

    <c:choose>
        <c:when test="${empty animes}">
            <p>No anime available.</p>
        </c:when>

        <c:otherwise>
            <ul>
                <c:forEach items="${animes}" var="anime">
                    <li>
                        <c:url var="detailsUrl" value="/animes/${anime.id}"/>

                        <a href="${detailsUrl}">
                            <c:out value="${anime.title}"/>
                        </a>

                        — <c:out value="${anime.genre}"/>
                    </li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>
</body>
</html>