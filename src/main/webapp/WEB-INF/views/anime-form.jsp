<%@ page contentType="text/html;charset=UTF-8" session="false" %>
<%@ taglib prefix="form"
           uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#090b14">

    <title>Add Anime | AnimeVerse</title>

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

            <a class="nav-link"
               href="${pageContext.request.contextPath}/animes">
                Explore Anime
            </a>

            <a class="nav-link active"
               href="${pageContext.request.contextPath}/about">
                About Us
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

    <section class="form-panel">

        <span class="eyebrow">EXPAND YOUR COLLECTION</span>

        <h1 class="page-title">
            Add a new <span class="gradient-text">anime.</span>
        </h1>

        <p class="muted">
            Add the details below to introduce another title
            to the AnimeVerse collection.
        </p>

        <form:form
                modelAttribute="anime"
                method="post"
                action="${pageContext.request.contextPath}/anime">

            <div class="form-field">
                <label for="title">Anime title</label>

                <form:input
                        path="title"
                        id="title"
                        cssClass="form-control"
                        placeholder="e.g. Naruto"
                        autocomplete="off"/>

                <form:errors
                        path="title"
                        cssClass="field-error"
                        element="div"/>
            </div>

            <div class="form-field">
                <label for="episodes">Number of episodes</label>

                <form:input
                        path="episodes"
                        id="episodes"
                        type="text"
                        cssClass="form-control"
                        placeholder="e.g. 220"/>

                <form:errors
                        path="episodes"
                        cssClass="field-error"
                        element="div"/>

                <span class="muted"
                      style="display:block; margin-top:6px; font-size:12px;">
                    Enter a number between 1 and 5000.
                </span>
            </div>

            <div class="form-field">
                <label for="releaseDate">Release date</label>

                <form:input
                        path="releaseDate"
                        id="releaseDate"
                        type="date"
                        cssClass="form-control"/>

                <form:errors
                        path="releaseDate"
                        cssClass="field-error"
                        element="div"/>
            </div>

            <div class="hero-actions">
                <button type="submit" class="btn btn-primary">
                    Save Anime <span>→</span>
                </button>

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/animes">
                    Cancel
                </a>
            </div>

        </form:form>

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