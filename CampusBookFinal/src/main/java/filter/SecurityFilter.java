
package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;


@WebFilter(urlPatterns = {
    "/student/*",
    "/admin/*",
    "/adminDashboard.jsp",
    "/manageFacilities.jsp",
    "/studentDashboard.jsp",
    "/facilities.jsp",
    "/booking.jsp",
    "/viewBookings.jsp"
})

public class SecurityFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res,
            FilterChain chain) throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        String path = request.getRequestURI()
                .substring(request.getContextPath().length());

        if ((path.startsWith("/admin/")
        || path.equals("/adminDashboard.jsp")
        || path.equals("/manageFacilities.jsp"))
                && !"Admin".equalsIgnoreCase(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        
if ((path.startsWith("/student/")
        || path.equals("/studentDashboard.jsp")
        || path.equals("/facilities.jsp")
        || path.equals("/booking.jsp")
        || path.equals("/viewBookings.jsp"))
        && !"Student".equalsIgnoreCase(role)) {

    response.sendError(HttpServletResponse.SC_FORBIDDEN);
    return;
}


        chain.doFilter(req, res);
    }
}
