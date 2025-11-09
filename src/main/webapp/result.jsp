<%@ page contentType="text-html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="my" uri="/WEB-INF/custom.tld" %>

<c:set var="language" value="${not empty requestScope.language ? requestScope.language : 'en'}" />

<!DOCTYPE html>
<html lang="${language}">
    <head>
        <meta charset="UTF-8">
        <title><my:translate fromLanguage="en" toLanguage="${language}">Check Result</my:translate></title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
        <style>
            body { justify-content: center; align-items: center; }
            .result-container { padding: 2rem; background-color: #2c2c2c; border-radius: 8px; text-align: center; }
            .back-button { display: inline-block; margin-top: 1.5rem; padding: 10px 20px; background-color: #00bcd4; color: #111; text-decoration: none; border-radius: 4px; font-size: 1rem; }
        </style>
    </head>
    <body>

        <div class="result-container">
            <h2><my:translate fromLanguage="en" toLanguage="${language}">Check Result</my:translate></h2>
            <table id="result-table">
                <thead>
                    <tr>
                        <th><my:translate fromLanguage="en" toLanguage="${language}">Parameter</my:translate></th>
                        <th><my:translate fromLanguage="en" toLanguage="${language}">Value</my:translate></th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>X</td>
                        <td><c:out value="${requestScope.checkResult.x}"/></td>
                    </tr>
                    <tr>
                        <td>Y</td>
                        <td><c:out value="${requestScope.checkResult.y}"/></td>
                    </tr>
                    <tr>
                        <td>R</td>
                        <td><c:out value="${requestScope.checkResult.r}"/></td>
                    </tr>
                    <tr>
                        <td><my:translate fromLanguage="en" toLanguage="${language}">Result</my:translate></td>
                        <td>
                            <c:if test="${requestScope.checkResult.hit}"><my:translate fromLanguage="en" toLanguage="${language}">Success</my:translate></c:if>
                            <c:if test="${not requestScope.checkResult.hit}"><my:translate fromLanguage="en" toLanguage="${language}">Failure</my:translate></c:if>
                        </td>
                    </tr>
                    <tr>
                        <td><my:translate fromLanguage="en" toLanguage="${language}">Timestamp</my:translate></td>
                        <td><c:out value="${requestScope.checkResult.timestamp}"/></td>
                    </tr>
                    <tr>
                        <td><my:translate fromLanguage="en" toLanguage="${language}">Process Time (ns)</my:translate></td>
                        <td><c:out value="${requestScope.checkResult.executionTime}"/></td>
                    </tr>
                </tbody>
            </table>

            <a href="${pageContext.request.contextPath}/?lang=${language}" class="back-button"><my:translate fromLanguage="en" toLanguage="${language}">Back to Main Page</my:translate></a>
        </div>

    </body>
</html>