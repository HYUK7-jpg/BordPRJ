package admin;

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


@WebServlet("/RegDelServlet")
public class RegDelServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String nick = request.getParameter("nick");
		
		System.out.println("삭제 서블릿 연결"+id+", "+nick);
		
		try {
			Connection con  = DBcon.getConnection();
			String sql = "DELETE FROM registers WHERE id = ? AND nick = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, id);
			pst.setString(2, nick);
			pst.executeUpdate();
			
			response.sendRedirect("adminPage.jsp");
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("유저 삭제 에러~~~");
		}
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

}
