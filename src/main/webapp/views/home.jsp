<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!doctype html>
<html lang="en">
<head>
    <title>Book list page</title>
    <jsp:include page="/fragments/css.jsp"/>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        .books-wrap { max-width: 1100px; }
        .books-table th, .books-table td { padding: 16px 18px; }
        .books-table td { font-size: 1.05rem; }
        .books-table thead th { font-size: 1.05rem; }
    </style>
</head>

<body class="bg-light">
<jsp:include page="/fragments/navbar.jsp"/>

<div class="container-fluid py-4">
    <div class="books-wrap mx-auto">
        <div class="d-flex align-items-center justify-content-between mb-3">
            <div>
                <h3 class="mb-1">Books</h3>
                <div class="text-muted">
                    empty? <b>${empty books}</b> • count: <b>${fn:length(books)}</b>
                </div>
            </div>
        </div>

        <div class="card shadow-sm border-0 rounded-4">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover table-striped align-middle mb-0 books-table">
                        <thead class="table-dark">
                        <tr>
                            <th style="width: 120px;" class="text-nowrap">ID</th>
                            <th>Title</th>
                            <th style="width: 160px;" class="text-nowrap">Pages</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach items="${books}" var="book">
                            <tr>
                                <td class="fw-semibold"><c:out value="${book.id}"/></td>
                                <td class="w-100"><c:out value="${book.title}"/></td>
                                <td><c:out value="${book.pages}"/></td>
                                <td class="text-end">
                                    <div class="d-inline-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/book/update?id=${book.id}"
                                           class="btn btn-sm btn-info">Update</a>

                                        <a href="${pageContext.request.contextPath}/book/delete?id=${book.id}"
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Delete this book?')">Delete</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty books}">
                            <tr>
                                <td colspan="3" class="text-center py-4 text-muted">
                                    No books found.
                                </td>
                            </tr>
                        </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>
</div>

</body>
</html>
