<%@ page contentType="text/html;charset=UTF-8" session="false" %>
<%@ taglib prefix="form"
           uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AnimeVerse | Add Anime</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 700px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .field {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
        }

        input {
            box-sizing: border-box;
            width: 100%;
            padding: 10px;
        }

        .error {
            color: #c62828;
            margin-top: 5px;
            font-size: 14px;
        }

        button {
            padding: 10px 18px;
            cursor: pointer;
        }
    </style>
</head>

<body>

<h1>Add New Anime</h1>

<p>
    Enter the anime information below.
</p>

<nav>
    <a href="${pageContext.request.contextPath}/anime">Anime List</a> |
    <a href="${pageContext.request.contextPath}/">Home</a>
</nav>

<hr>

<form:form
        modelAttribute="anime"
        method="post"
        action="${pageContext.request.contextPath}/anime">

    <div class="field">
        <label for="title">Title</label>

        <form:input path="title" id="title"/>

        <form:errors
                path="title"
                cssClass="error"
                element="div"/>
    </div>

    <div class="field">
        <label for="episodes">Episodes</label>

        <%-- Text allows us to test invalid input such as "abc". --%>
        <form:input
                path="episodes"
                id="episodes"
                type="text"/>

        <form:errors
                path="episodes"
                cssClass="error"
                element="div"/>
    </div>

    <div class="field">
        <label for="releaseDate">Release Date</label>

        <form:input
                path="releaseDate"
                id="releaseDate"
                type="date"/>

        <form:errors
                path="releaseDate"
                cssClass="error"
                element="div"/>
    </div>

    <button type="submit">Save Anime</button>

</form:form>

</body>
</html>