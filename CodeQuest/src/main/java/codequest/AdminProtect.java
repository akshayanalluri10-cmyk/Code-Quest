
package codequest;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter(urlPatterns = {
	    "/admin-dashboard.jsp",
	    "/add-question",
	    "/add-question.jsp",
	    "/view-questions",
	    "/view-questions.jsp"
	})
public class AdminProtect implements Filter {

    @Override
    public void doFilter(
            ServletRequest servletRequest,
            ServletResponse servletResponse,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request =
            (HttpServletRequest) servletRequest;

        HttpServletResponse response =
            (HttpServletResponse) servletResponse;

        HttpSession session =
            request.getSession(false);

        if (session == null ||
            session.getAttribute("adminId") == null) {

            response.sendRedirect(
                request.getContextPath() +
                "/admin-login.jsp");
            return;
        }

        response.setHeader("Cache-Control",
            "no-store, no-cache, must-revalidate");

        chain.doFilter(request, response);
    }
}
