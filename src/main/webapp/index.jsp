<%@ page contentType="text-html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="my" uri="/WEB-INF/custom.tld" %>

<c:set var="language" value="${not empty param.lang ? param.lang : 'en'}" />

<!DOCTYPE html>
<html lang="${language}">
    <head>
        <meta charset="UTF-8">
        <title>Web Lab 2</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>

        <header id="main-header">
            <p>Amr Ibrahim Genidy Mohamed</p>
            <p>Group P3231</p>
            <p>Variant: 2888</p>
        </header>

        <div class="language-switcher">
            <a href="?lang=en" class="${language == 'en' ? 'active' : ''}">English</a> |
            <a href="?lang=ru" class="${language == 'ru' ? 'active' : ''}">Russian</a>
        </div>

        <main class="container">
            <section class="input-section">
                <canvas id="graph" width="300" height="300"></canvas>
                <form id="data-form" method="GET" action="${pageContext.request.contextPath}/controller" novalidate>

                    <input type="hidden" name="lang" value="${language}">
                    <fieldset id="x-values">
                        <legend><my:translate fromLanguage="en" toLanguage="${language}">Select X:</my:translate></legend>
                        <div>
                            <label><input type="radio" name="x" value="-2"> -2</label>
                            <label><input type="radio" name="x" value="-1.5"> -1.5</label>
                            <label><input type="radio" name="x" value="-1"> -1</label>
                            <label><input type="radio" name="x" value="-0.5"> -0.5</label>
                            <label><input type="radio" name="x" value="0" checked> 0</label>
                            <label><input type="radio" name="x" value="0.5"> 0.5</label>
                            <label><input type="radio" name="x" value="1"> 1</label>
                            <label><input type="radio" name="x" value="1.5"> 1.5</label>
                            <label><input type="radio" name="x" value="2"> 2</label>
                        </div>
                    </fieldset>

                    <label for="y-input"><my:translate fromLanguage="en" toLanguage="${language}">Enter Y (-5 to 3):</my:translate></label>
                    <input type="text" id="y-input" name="y" placeholder="e.g., 1.23">

                    <fieldset id="r-values">
                        <legend><my:translate fromLanguage="en" toLanguage="${language}">Select R:</my:translate></legend>
                        <div>
                            <label><input type="radio" name="r" value="1" checked> 1</label>
                            <label><input type="radio" name="r" value="1.5"> 1.5</label>
                            <label><input type="radio" name="r" value="2"> 2</label>
                            <label><input type="radio" name="r" value="2.5"> 2.5</label>
                            <label><input type="radio" name="r" value="3"> 3</label>
                        </div>
                    </fieldset>

                    <div id="error-container"></div>

                    <div id="form-buttons">
                        <button type="submit"><my:translate fromLanguage="en" toLanguage="${language}">Check</my:translate></button>
                        <button type="reset" type="button"><my:translate fromLanguage="en" toLanguage="${language}">Reset</my:translate></button>
                        <button id="clear-history-button" type="button"><my:translate fromLanguage="en" toLanguage="${language}">Clear History</my:translate></button>
                    </div>
                </form>
            </section>

            <section class="results-section">
                <h2><my:translate fromLanguage="en" toLanguage="${language}">Results</my:translate></h2>
                <div class="table-container">
                    <table id="result-table">
                        <thead>
                            <tr>
                                <th>X</th>
                                <th>Y</th>
                                <th>R</th>
                                <th><my:translate fromLanguage="en" toLanguage="${language}">Result</my:translate></th>
                                <th><my:translate fromLanguage="en" toLanguage="${language}">Timestamp</my:translate></th>
                                <th><my:translate fromLanguage="en" toLanguage="${language}">Process Time (ns)</my:translate></th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${sessionScope.results}">
                                <tr>
                                    <td><c:out value="${result.x}"/></td>
                                    <td><c:out value="${result.y}"/></td>
                                    <td><c:out value="${result.r}"/></td>
                                    <td>
                                        <c:if test="${result.hit}"><my:translate fromLanguage="en" toLanguage="${language}">Success</my:translate></c:if>
                                        <c:if test="${not result.hit}"><my:translate fromLanguage="en" toLanguage="${language}">Failure</my:translate></c:if>
                                    </td>
                                    <td><c:out value="${result.timestamp}"/></td>
                                    <td><c:out value="${result.executionTime}"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </section>
        </main>

        <script>
            const CONTEXT_PATH = "${pageContext.request.contextPath}";
            const historyPoints = [
            <c:forEach var="result" items="${sessionScope.results}" varStatus="status">
                {
                x: ${result.x},
                y: ${result.y},
                r: ${result.r},
                hit: ${result.hit}
                }<c:if test="${!status.last}">,</c:if>
            </c:forEach>
            ];
        </script>
        <script src="${pageContext.request.contextPath}/js/main.js"></script>

    </body>
</html>