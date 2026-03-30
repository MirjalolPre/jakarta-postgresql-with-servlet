<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <title>Add New Book</title>
  <jsp:include page="/fragments/css.jsp"/>
</head>
<body class="bg-light">
<jsp:include page="/fragments/navbar.jsp"/>

<div class="container py-4" style="max-width: 900px;">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <div>
      <h3 class="mb-1">Add New Book</h3>
      <div class="text-muted">Create a new book record</div>
    </div>
    <a class="btn btn-outline-secondary"
       href="${pageContext.request.contextPath}/guys">Back</a>
  </div>

  <div class="card shadow-sm border-0 rounded-4">
    <div class="card-body p-4">
      <form method="post" action="${pageContext.request.contextPath}/book/add">
        <div class="mb-3">
          <label class="form-label" for="title">Title</label>
          <input class="form-control form-control-lg"
                 id="title"
                 name="title"
                 type="text"
                 placeholder="e.g. Java 2 Jakarta"
                 required
                 maxlength="200">
        </div>

        <div class="mb-3">
          <label class="form-label" for="pages">Pages</label>
          <input class="form-control form-control-lg"
                 id="pages"
                 name="pages"
                 type="number"
                 min="1"
                 max="100000"
                 placeholder="e.g. 455"
                 required>
          <div class="form-text">Enter a positive number</div>
        </div>

        <div class="d-flex gap-2 justify-content-end">
          <a class="btn btn-light" href="${pageContext.request.contextPath}/guys">Cancel</a>
          <button type="submit" class="btn btn-primary px-4">Create</button>
        </div>
      </form>
    </div>
  </div>
</div>

</body>
</html>
