<%@ page contentType="text/html;charset=UTF-8" session="false" %>

<%@ taglib prefix="form"
           uri="http://www.springframework.org/tags/form" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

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

<!-- Header -->
<header class="site-header">
    <div class="site-shell header-inner">

        <a class="brand"
           href="${pageContext.request.contextPath}/">

            <span class="brand-mark">✦</span>

            <span>
                Anime<span class="brand-accent">Verse</span>
            </span>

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


<!-- Main content -->
<main class="site-shell">

    <section class="page-top">

        <a class="card-link"
           href="${pageContext.request.contextPath}/animes">
            ← Back to collection
        </a>

    </section>


    <section class="form-panel">

        <span class="eyebrow">
            EXPAND YOUR COLLECTION
        </span>

        <h1 class="page-title">
            Add a new
            <span class="gradient-text">anime.</span>
        </h1>

        <p class="muted">
            Add the details below to introduce another title
            to the AnimeVerse collection.
        </p>


        <!-- Display image upload errors -->
        <c:if test="${not empty imageError}">

            <div class="error-panel"
                 role="alert"
                 style="margin-bottom: 22px;">

                <strong>Image upload failed</strong>

                <p style="margin-bottom: 0;">
                    <c:out value="${imageError}"/>
                </p>

            </div>

        </c:if>


        <!-- Anime form -->
        <form:form
                modelAttribute="anime"
                method="post"
                enctype="multipart/form-data"
                action="${pageContext.request.contextPath}/anime">


            <!-- Anime title -->
            <div class="form-field">

                <label for="title">
                    Anime title
                </label>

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


            <!-- Episodes -->
            <div class="form-field">

                <label for="episodes">
                    Number of episodes
                </label>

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
                      style="display: block;
                             margin-top: 6px;
                             font-size: 12px;">

                    Enter a number between 1 and 5000.

                </span>

            </div>


            <!-- Release date -->
            <div class="form-field">

                <label for="releaseDate">
                    Release date
                </label>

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


            <!-- Anime image -->
            <div class="form-field">

                <label for="image">
                    Anime poster
                </label>

                <input
                        type="file"
                        id="image"
                        name="image"
                        class="form-control"
                        accept="image/png,image/jpeg,image/gif">

                <span class="muted"
                      style="display: block;
                             margin-top: 6px;
                             font-size: 12px;">

                    Supported formats: PNG, JPEG, GIF.
                    Maximum size: 5 MB.

                </span>


                <!-- Client-side preview -->
                <div id="previewContainer"
                     style="display: none; margin-top: 18px;">

                    <p class="muted"
                       style="font-size: 13px;">

                        Image preview

                    </p>

                    <img
                            id="imagePreview"
                            alt="Selected anime poster preview"
                            style="width: 180px;
                                   height: 240px;
                                   object-fit: cover;
                                   border-radius: 14px;
                                   border: 1px solid var(--border);">

                </div>

                <div id="clientImageError"
                     class="field-error"
                     role="alert"
                     style="display: none;">
                </div>

            </div>


            <!-- Actions -->
            <div class="hero-actions">

                <button type="submit"
                        class="btn btn-primary">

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


<!-- Footer -->
<footer class="site-footer">

    <div class="site-shell footer-inner">

        <a class="brand"
           href="${pageContext.request.contextPath}/">

            <span class="brand-mark">✦</span>

            <span>
                Anime<span class="brand-accent">Verse</span>
            </span>

        </a>

        <span>
            Discover stories. Explore new worlds.
        </span>

    </div>

</footer>


<!-- Image preview -->
<script>
    const imageInput = document.getElementById("image");
    const previewContainer =
        document.getElementById("previewContainer");
    const imagePreview = document.getElementById("imagePreview");
    const clientImageError =
        document.getElementById("clientImageError");

    const MAX_FILE_SIZE = 5 * 1024 * 1024;

    const ALLOWED_TYPES = [
        "image/png",
        "image/jpeg",
        "image/gif"
    ];

    let previewUrl = null;

    function clearPreview() {
        if (previewUrl) {
            URL.revokeObjectURL(previewUrl);
            previewUrl = null;
        }

        imagePreview.removeAttribute("src");
        previewContainer.style.display = "none";
    }

    function showImageError(message) {
        clientImageError.textContent = message;
        clientImageError.style.display = "block";
    }

    function clearImageError() {
        clientImageError.textContent = "";
        clientImageError.style.display = "none";
    }

    imageInput.addEventListener("change", function () {
        clearPreview();
        clearImageError();

        const file = this.files && this.files[0];

        if (!file) {
            return;
        }

        if (!ALLOWED_TYPES.includes(file.type)) {
            this.value = "";
            showImageError(
                "Please select a PNG, JPEG, or GIF image."
            );
            return;
        }

        if (file.size > MAX_FILE_SIZE) {
            this.value = "";
            showImageError(
                "Image size must not exceed 5 MB."
            );
            return;
        }

        previewUrl = URL.createObjectURL(file);

        imagePreview.src = previewUrl;
        previewContainer.style.display = "block";
    });
</script>

</body>
</html>