<%@ page contentType="text/html;charset=UTF-8" session="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#090b14">

    <title>Anime Not Found | AnimeVerse</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
</head>

<body>

<header class="site-header">
    <div class="site-shell header-inner">

        <a class="brand" href="${pageContext.request.contextPath}/">
            <span class="brand-mark">✦</span>
            <span>Anime<span class="brand-accent">Verse</span></span>
        </a>

        <nav class="nav-links">
            <a class="nav-link"
               href="${pageContext.request.contextPath}/">Home</a>

            <a class="nav-link"
               href="${pageContext.request.contextPath}/animes">Explore Anime</a>

            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/anime/new">
                + Add Anime
            </a>
        </nav>

    </div>
</header>

<main class="site-shell not-found-layout">

    <section class="not-found-card">

        <p class="error-code">404</p>

        <span class="eyebrow">THIS STORY IS MISSING</span>

        <h1 class="page-title">
            Anime not <span class="gradient-text">found.</span>
        </h1>

        <p class="error-description">
            <c:choose>
                <c:when test="${not empty message}">
                    <c:out value="${message}"/>
                </c:when>
                <c:otherwise>
                    We couldn't find the anime you're looking for.
                    It may not exist in our collection.
                </c:otherwise>
            </c:choose>
        </p>

        <div class="hero-actions">
            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/animes">
                Browse anime →
            </a>

            <a class="btn btn-secondary"
               href="${pageContext.request.contextPath}/">
                Return Home
            </a>
        </div>

    </section>

</main>

<footer class="site-footer">
    <div class="site-shell footer-inner">

        <a class="brand" href="${pageContext.request.contextPath}/">
            <span class="brand-mark">✦</span>
            <span>Anime<span class="brand-accent">Verse</span></span>
        </a>

        <span>Discover stories. Explore new worlds.</span>

    </div>
</footer>

</body>
</html>