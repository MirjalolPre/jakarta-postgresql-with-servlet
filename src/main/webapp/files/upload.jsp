<%-- src/main/webapp/files/upload.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Upload file</title>
    <jsp:include page="/fragments/css.jsp" />
</head>
<body>
<div class="container py-4">
    <form enctype="multipart/form-data"
          action="${pageContext.request.contextPath}/upload"
          method="post">
        <div class="mb-3">
            <label for="file" class="form-label">Upload file</label>
            <input type="file" name="file" id="file" class="form-control">
        </div>
        <button type="submit" class="btn btn-success">Upload</button>
    </form>
</div>
</body>
</html>
