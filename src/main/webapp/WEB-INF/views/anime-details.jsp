
<%@ page contentType="text/html;charset=UTF-8" session="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#090b14">

    <title>
        <c:out value="${anime.title}"/> | AnimeVerse
    </title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
</head>

<body>

<header class="site-header">
    <div class="site-shell header-inner">

        <a class="brand"
           href="${pageContext.request.contextPath}/">
            <span class="brand-mark">✦</span>
            <span>Anime<span class="brand-accent">Verse</span></span>
        </a>

        <nav class="nav-links">
            <a class="nav-link"
               href="${pageContext.request.contextPath}/">
                Home
            </a>

            <a class="nav-link active"
               href="${pageContext.request.contextPath}/animes">
                Explore Anime
            </a>

            <a class="nav-link"
               href="${pageContext.request.contextPath}/about">
                About Us
            </a>

            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/anime/new">
                + Add Anime
            </a>
        </nav>

    </div>
</header>

<main class="site-shell">

    <section class="page-top">
        <a class="card-link"
           href="${pageContext.request.contextPath}/animes">
            ← Back to collection
        </a>
    </section>

    <section class="details-hero">

        <div class="details-copy">

            <span class="eyebrow">
                ANIMEVERSE · TITLE DETAILS
            </span>

            <h1 class="details-title">
                <span class="gradient-text">
                    <c:out value="${anime.title}"/>
                </span>
            </h1>

            <p class="muted">
                <c:choose>
                    <c:when test="${not empty anime.genre}">
                        <c:out value="${anime.genre}"/>
                    </c:when>
                    <c:otherwise>
                        Anime Collection
                    </c:otherwise>
                </c:choose>
            </p>

            <p class="details-synopsis">
                <c:choose>
                    <c:when test="${not empty anime.synopsis}">
                        <c:out value="${anime.synopsis}"/>
                    </c:when>
                    <c:otherwise>
                        Explore this anime and discover its story.
                    </c:otherwise>
                </c:choose>
            </p>

            <div class="details-actions">

                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/animes">
                    Explore more anime →
                </a>

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/">
                    Back to Home
                </a>

            </div>

        </div>

        <div class="details-art">

            <div class="anime-poster${not empty anime.imageUrl ? ' has-image' : ''}">

                <c:choose>
                    <c:when test="${not empty anime.imageUrl}">

                        <img
                            class="anime-poster-image"
                            src="${pageContext.request.contextPath}${anime.imageUrl}"
                            alt="Anime poster">

                        <div class="anime-poster-scrim"></div>

                    </c:when>
                </c:choose>

                <span class="poster-kicker">
                    ANIMEVERSE COLLECTION
                </span>

                <span class="poster-number">
                    #<c:out value="${anime.id}"/>
                </span>

            </div>

        </div>

    </section>

    <section class="section">

        <div class="section-heading">
            <div>
                <span class="eyebrow">AT A GLANCE</span>
                <h2>Anime information</h2>
                <p>More details about this title.</p>
            </div>
        </div>

        <div class="data-grid">

            <div class="data-item">
                <span class="data-label">Anime ID</span>
                <span class="data-value">
                    #<c:out value="${anime.id}"/>
                </span>
            </div>

            <div class="data-item">
                <span class="data-label">Release Year</span>
                <span class="data-value">
                    <c:choose>
                        <c:when test="${anime.releaseYear > 0}">
                            <c:out value="${anime.releaseYear}"/>
                        </c:when>
                        <c:otherwise>—</c:otherwise>
                    </c:choose>
                </span>
            </div>

            <div class="data-item">
                <span class="data-label">Episodes</span>
                <span class="data-value">
                    <c:choose>
                        <c:when test="${anime.episodes > 0}">
                            <c:out value="${anime.episodes}"/>
                        </c:when>
                        <c:otherwise>
                            Not specified
                        </c:otherwise>
                    </c:choose>
                </span>
            </div>

            <div class="data-item">
                <span class="data-label">Release Date</span>
                <span class="data-value">
                    <c:choose>
                        <c:when test="${not empty anime.releaseDate}">
                            <c:out value="${anime.releaseDate}"/>
                        </c:when>
                        <c:otherwise>
                            Not specified
                        </c:otherwise>
                    </c:choose>
                </span>
            </div>

        </div>

    </section>

</main>

<footer class="site-footer">
    <div class="site-shell footer-inner">

        <a class="brand"
           href="${pageContext.request.contextPath}/">
            <span class="brand-mark">✦</span>
            <span>Anime<span class="brand-accent">Verse</span></span>
        </a>

        <span>Discover stories. Explore new worlds.</span>

    </div>
</footer>

</body>
</html>
