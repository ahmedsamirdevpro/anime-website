<%@ page contentType="text/html;charset=UTF-8" session="false" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#090b14">

    <title>About Us | AnimeVerse</title>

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

            <a class="nav-link active"
               href="${pageContext.request.contextPath}/about">About Us</a>

            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/anime/new">
                + Add Anime
            </a>
        </nav>

    </div>
</header>

<main class="site-shell">

    <section class="about-hero">

        <div class="about-copy">

            <div class="about-symbol" aria-hidden="true">✦</div>

            <span class="eyebrow">OUR STORY · OUR UNIVERSE</span>

            <h1 class="page-title">
                More than titles.
                <span class="gradient-text">A world of stories.</span>
            </h1>

            <p>
                AnimeVerse is a small catalog built for anime fans
                who enjoy discovering memorable stories, exploring
                different worlds, and keeping track of their favorite
                titles in one place.
            </p>

            <p>
                Our goal is simple: make discovering and browsing
                anime straightforward, enjoyable, and accessible.
                Every great adventure starts with a story.
            </p>

            <div class="hero-actions">
                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/animes">
                    Explore the collection →
                </a>

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/">
                    Back to Home
                </a>
            </div>

        </div>

    </section>

    <section class="section">

        <div class="section-heading">
            <div>
                <span class="eyebrow">WHAT WE VALUE</span>
                <h2>Made for anime discovery</h2>
                <p>A simple experience focused on the stories.</p>
            </div>
        </div>

        <div class="data-grid">

            <article class="about-feature">
                <span class="feature-icon" aria-hidden="true">✦</span>
                <h3>Discover</h3>
                <p>
                    Browse anime titles and find something new
                    to add to your watchlist.
                </p>
            </article>

            <article class="about-feature">
                <span class="feature-icon" aria-hidden="true">◇</span>
                <h3>Explore</h3>
                <p>
                    Learn more about each title through its
                    details, release information, and synopsis.
                </p>
            </article>

            <article class="about-feature">
                <span class="feature-icon" aria-hidden="true">＋</span>
                <h3>Contribute</h3>
                <p>
                    Expand the collection by adding anime
                    titles through the website's form.
                </p>
            </article>

            <article class="about-feature">
                <span class="feature-icon" aria-hidden="true">◎</span>
                <h3>Keep it simple</h3>
                <p>
                    A clean interface that helps you focus
                    on the content, without unnecessary clutter.
                </p>
            </article>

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