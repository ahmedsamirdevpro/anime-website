<%@ page contentType="text/html;charset=UTF-8" session="false" %>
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
        <a href="${pageContext.request.contextPath}/anime">Anime List</a> |
        <a href="${pageContext.request.contextPath}/about">About Us</a>
    </nav>

    <p>
        <a href="${pageContext.request.contextPath}/anime/new">
            Add New Anime
        </a>
    </p>

    <c:choose>
        <c:when test="${empty animes}">
            <p>No anime available.</p>
        </c:when>

        <c:otherwise>
            <table border="1" cellpadding="8">
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Episodes</th>
                        <th>Release Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${animes}" var="anime">
                        <tr>
                            <td>
                                <c:out value="${anime.title}"/>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${anime.episodes > 0}">
                                        <c:out value="${anime.episodes}"/>
                                    </c:when>
                                    <c:otherwise>-</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:out value="${anime.releaseDate}"/>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</body>
</html>