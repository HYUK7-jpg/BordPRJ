package upDel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import dao.DBcon;


@WebServlet("/DelServlet")
public class DelServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("서블릿 호출");
		String bordno = request.getParameter("bordno");
		System.out.println(bordno);
		
		try {
			Connection con = DBcon.getConnection();
			String sql = "DELETE FROM boards WHERE bordno = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, bordno);
			pst.executeUpdate();
			
			String sql2= "DELETE FROM comments WHERE bordno = ?";
			PreparedStatement pst2 = con.prepareStatement(sql2);
			pst2.setString(1, sql2);
			pst2.executeUpdate();
			
			response.sendRedirect("index.jsp");
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("연결문제");
		}
	}



}
