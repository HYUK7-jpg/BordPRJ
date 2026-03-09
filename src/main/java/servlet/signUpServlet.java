package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet("/signUpServlet")
public class signUpServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String s = request.getParameter("nick");
		System.out.println(s);
		
		
		if ( s.equals("별명")) {
			
			System.out.println("중복검사 결격");
			response.sendRedirect("signUp.jsp");
			return;
		}
		
		
		System.out.println("통과");
		
		
	}

}
