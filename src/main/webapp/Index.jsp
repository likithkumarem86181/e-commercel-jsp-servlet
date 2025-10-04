<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="in.techtutorial.connection.DbCon" %>
    <%@page import="in.techtutorial.dao.ProductDao"%>
    <%@page import="in.techtutorial.model.*"%>
    <%@page import="java.util.*"%>
    <%
User auth = (User) request.getSession().getAttribute("auth");
if (auth != null) {
    request.setAttribute("auth", auth);
}
ProductDao pd = new ProductDao(DbCon.getConnection());
List<Product> products = pd.getAllProducts();
ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart-list");
if (cart_list != null) {
	request.setAttribute("cart_list", cart_list);
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<%@include file="includes/head.jsp" %>
<title>Welcome page</title>
</head>
<body>
<%@include file="includes/navbar.jsp" %>
<div class="container" style="background-color:#f8f9fa;" >
    <div class="card-header bg-primary text-white text-center my-4 py-2 fs-4 shadow-sm">
        🛍️ Our Products
    </div>
    <div class="row">
        <%
        if (!products.isEmpty()) {
            for (Product p : products) {
        %>
        <div class="col-md-3 my-3">
            <div class="card h-100 shadow-lg border-0 rounded-4 hover-shadow">
                <!-- Product Image -->
                <img class="card-img-top rounded-top-4" src="ProductImages/<%=p.getImage() %>" 
                     alt="<%=p.getName() %>" style="height:200px; object-fit:cover;">

                <!-- Product Body -->
                <div class="card-body text-center">
                    <h5 class="card-title fw-bold text-dark"><%=p.getName() %></h5>
                    <h6 class="text-success fw-bold">₹<%=p.getPrice() %></h6>
                    <span class="badge bg-secondary"><%=p.getCategory() %></span>

                    <!-- Buttons -->
                    <div class="mt-4 d-flex justify-content-between">
                        <a class="btn btn-outline-dark w-50 me-2" 
                           href="add-to-cart?id=<%=p.getId()%>">
                           <i class="bi bi-cart-plus"></i> Add to Cart
                        </a> 
                        <a class="btn btn-success w-50" 
                           href="order-now?quantity=1&id=<%=p.getId()%>">
                           <i class="bi bi-bag-check"></i> Buy Now
                        </a>
                    </div>
                </div>
            </div>
        </div>
			<%
			}
			} else {
			out.println("There is no proucts");
			}
			%>

		</div>
	</div>
<%@include file="includes/footer.jsp" %>
</body>
</html>