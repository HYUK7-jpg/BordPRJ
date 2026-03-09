package upDel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import dao.DBcon;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("서블릿 호출");
		String bordno = request.getParameter("bordno");
		System.out.println(bordno);
		
		String texts = request.getParameter("texts");
		System.out.println(texts);
		
		try {
			Connection con = DBcon.getConnection();
			String sql = "UPDATE boards SET texts = ? WHERE bordno = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, texts);
			pst.setString(2, bordno);
			pst.executeUpdate();
			
			response.sendRedirect("index.jsp");
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("연결문제");
		}
		
		
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

}
