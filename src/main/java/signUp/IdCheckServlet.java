package signUp;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import dao.DBcon;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/IdCheckServlet")
public class IdCheckServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("ID중복확인서블릿 호출");
		String id = request.getParameter("id");
		
		
		try {
			Connection con = DBcon.getConnection();
			String sql = "SELECT id FROM registers WHERE id = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, id);
			ResultSet rs = pst.executeQuery();
			
			String ans = null;
			if(rs.next()) {
				System.out.println(rs.getString("id"));
			}else {
				ans="중복 없음";
			}
			
			PrintWriter out= response.getWriter();
			out.print(ans);
			
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("ID중복검사 에러");
		}
		
	}

}
