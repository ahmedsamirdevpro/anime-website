
<%@ page contentType="text/html;charset=UTF-8" session="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#090b14">

    <title>AnimeVerse — Explore Anime</title>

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

        <span class="eyebrow">
            THE ANIME COLLECTION
        </span>

        <h1 class="page-title">
            Discover your next
            <span class="gradient-text">favorite.</span>
        </h1>

        <p>
            From unforgettable adventures to mind-bending mysteries,
            explore the stories waiting for you in our anime collection.
        </p>

    </section>

    <section class="section">

        <div class="section-heading">
            <div>
                <h2>Explore the collection</h2>
                <p>Browse the titles available in AnimeVerse.</p>
            </div>

            <a class="btn btn-secondary"
               href="${pageContext.request.contextPath}/anime/new">
                + New title
            </a>
        </div>

        <c:choose>

            <c:when test="${empty animes}">

                <div class="panel">
                    <span class="eyebrow">NOTHING HERE YET</span>

                    <h2>No anime available</h2>

                    <p class="muted">
                        Start building your collection by adding your
                        first anime title.
                    </p>

                    <a class="btn btn-primary"
                       href="${pageContext.request.contextPath}/anime/new">
                        Add your first anime →
                    </a>
                </div>

            </c:when>

            <c:otherwise>

                <div class="anime-grid">

                    <c:forEach items="${animes}"
                               var="anime"
                               varStatus="status">

                        <article class="anime-card">

                            <!-- Real uploaded image, or CSS fallback -->
                            <div class="anime-poster${not empty anime.imageUrl ? ' has-image' : ''}">

                                <c:choose>
                                    <c:when test="${not empty anime.imageUrl}">

                                        <img
                                            class="anime-poster-image"
                                            src="${pageContext.request.contextPath}${anime.imageUrl}"
                                            alt="Anime poster"
                                            loading="lazy">

                                        <div class="anime-poster-scrim"></div>

                                        <span class="poster-kicker">
                                            ANIMEVERSE SELECT
                                        </span>

                                        <span class="poster-number">
                                            #<c:out value="${anime.id}"/>
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="poster-kicker">
                                            ANIMEVERSE SELECT
                                        </span>

                                        <span class="poster-number">
                                            <c:out value="${status.count}"/>
                                        </span>

                                    </c:otherwise>
                                </c:choose>

                            </div>

                            <div class="anime-card-body">

                                <p class="card-meta">
                                    <c:choose>
                                        <c:when test="${not empty anime.genre}">
                                            <c:out value="${anime.genre}"/>
                                        </c:when>
                                        <c:otherwise>
                                            ANIME COLLECTION
                                        </c:otherwise>
                                    </c:choose>
                                </p>

                                <h3>
                                    <c:out value="${anime.title}"/>
                                </h3>

                                <p class="card-description">
                                    <c:choose>
                                        <c:when test="${not empty anime.synopsis}">
                                            <c:out value="${anime.synopsis}"/>
                                        </c:when>
                                        <c:otherwise>
                                            Discover this title and explore its story.
                                        </c:otherwise>
                                    </c:choose>
                                </p>

                                <div class="muted"
                                     style="font-size: 12px; margin-bottom: 18px;">

                                    <c:if test="${anime.releaseYear > 0}">
                                        <span>
                                            <c:out value="${anime.releaseYear}"/>
                                        </span>
                                    </c:if>

                                    <c:if test="${anime.episodes > 0}">
                                        <span>
                                            · <c:out value="${anime.episodes}"/>
                                            episodes
                                        </span>
                                    </c:if>

                                    <c:if test="${not empty anime.releaseDate}">
                                        <span>
                                            · <c:out value="${anime.releaseDate}"/>
                                        </span>
                                    </c:if>

                                </div>

                                <c:url var="detailsUrl"
                                       value="/animes/${anime.id}"/>

                                <a class="card-link" href="${detailsUrl}">
                                    View details <span>↗</span>
                                </a>

                            </div>

                        </article>

                    </c:forEach>

                </div>

            </c:otherwise>

        </c:choose>

    </section>

    <section class="panel">

        <div class="section-heading">
            <div>
                <span class="eyebrow">GROW YOUR COLLECTION</span>
                <h2>Know a great anime?</h2>
                <p>Add another title to the AnimeVerse collection.</p>
            </div>

            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/anime/new">
                Add Anime →
            </a>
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
