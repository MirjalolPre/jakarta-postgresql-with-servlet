<%--
  Created by IntelliJ IDEA.
  User: mirjalol
  Date: 19/01/26
  Time: 20:44
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>download</title>
  <meta charset="UTF-8">
  <title>Upload file</title>
  <jsp:include page="/fragments/css.jsp" />
</head>
<body>
<div class="container py-4">
  <form
        action="${pageContext.request.contextPath}/download"
        method="post">
    <div class="mb-3">
      <label for="file" class="form-label">Download file</label>
      <input type="text" name="file" id="file" class="form-control">
    </div>
    <button type="submit" class="btn btn-success">Download</button>
  </form>
</div>
</body>
</html>
