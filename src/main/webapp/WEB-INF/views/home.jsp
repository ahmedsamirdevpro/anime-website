
<%@ page contentType="text/html;charset=UTF-8" session="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#090b14">

    <title>AnimeVerse — Discover Your Next Adventure</title>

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
            <a class="nav-link active"
               href="${pageContext.request.contextPath}/">
                Home
            </a>

            <a class="nav-link"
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

    <section class="hero">

        <div class="hero-copy">
            <span class="eyebrow">
                <span>✦</span>
                YOUR NEXT ADVENTURE STARTS HERE
            </span>

            <h1>
                Enter a world of
                <span class="gradient-text">endless stories.</span>
            </h1>

            <p class="hero-description">
                Explore unforgettable worlds, discover legendary
                characters, and find the anime that speaks to you.
                Your next favorite story is waiting.
            </p>

            <div class="hero-actions">
                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/animes">
                    Explore the Collection <span>→</span>
                </a>

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/about">
                    About AnimeVerse
                </a>
            </div>
        </div>

        <div class="hero-art" aria-hidden="true">
            <div class="hero-orb"></div>

            <div class="hero-poster hero-poster-back">
                <span class="poster-label">DISCOVER SOMETHING NEW</span>
                <span class="poster-title">NEW<br>WORLDS.</span>
            </div>

            <div class="hero-poster">
                <span class="poster-label">ANIMEVERSE COLLECTION</span>
                <span class="poster-title">YOUR<br>NEXT<br>STORY.</span>
            </div>
        </div>

    </section>

    <section class="section">

        <div class="section-heading">
            <div>
                <span class="eyebrow">HANDPICKED FOR YOU</span>
                <h2>Featured anime</h2>
                <p>Start exploring some of our featured titles.</p>
            </div>

            <a class="btn btn-secondary"
               href="${pageContext.request.contextPath}/animes">
                View all anime <span>→</span>
            </a>
        </div>

        <div class="anime-grid">

            <c:forEach items="${featuredAnimes}"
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
                                    0<c:out value="${status.count}"/>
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

                        <c:url var="detailsUrl"
                               value="/animes/${anime.id}"/>

                        <a class="card-link" href="${detailsUrl}">
                            Discover anime <span>↗</span>
                        </a>

                    </div>

                </article>

            </c:forEach>

        </div>

    </section>

    <section class="panel">
        <div class="section-heading">
            <div>
                <span class="eyebrow">BUILT FOR ANIME FANS</span>
                <h2>Your next favorite is out there.</h2>
                <p>
                    Browse the collection and discover another
                    story worth remembering.
                </p>
            </div>

            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/animes">
                Browse collection →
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
