<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="uri" value="${pageContext.request.requestURI}" />
<c:set var="path" value="${fn:substringAfter(uri, ctx)}" />

<nav class="navbar navbar-expand-lg navbar-dark bg-dark border-bottom border-secondary">
  <div class="container-fluid">

    <a class="navbar-brand fw-bold" href="${ctx}/">MyApp</a>

    <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse" data-bs-target="#mainNavbar"
            aria-controls="mainNavbar" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="mainNavbar">

      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link ${path eq '/book/add' ? 'active' : ''}"
             href="${ctx}/book/add">Add New Book</a>
        </li>

        <li class="nav-item">
          <a class="nav-link ${fn:startsWith(path, '/books') ? 'active' : ''}"
             href="${ctx}/books">Books</a>
        </li>

        <li class="nav-item">
          <a class="nav-link ${fn:startsWith(path, '/upload') ? 'active' : ''}"
             href="${ctx}/upload">Upload</a>
        </li>
      </ul>

      <div class="d-flex align-items-center gap-2 flex-wrap flex-lg-nowrap">
        <form class="d-flex align-items-center gap-2 my-2 my-lg-0"
              role="search"
              action="${ctx}/search"
              method="get">
          <input class="form-control"
                 type="search"
                 name="q"
                 value="${param.q}"
                 placeholder="Search"
                 aria-label="Search"
                 style="width: 260px;" />
          <button class="btn btn-outline-light" type="submit">Search</button>
        </form>

        <a class="btn btn-success my-2 my-lg-0" href="${ctx}/login">Login</a>
      </div>

    </div>
  </div>
</nav>
