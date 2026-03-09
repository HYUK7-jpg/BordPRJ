package signUp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import dao.DBcon;


@WebServlet("/NickCheckServlet")
public class NickCheckServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("닉네임 중복확인서블릿 호출");
		String nick = request.getParameter("nick");
		
		try {
			Connection con = DBcon.getConnection();
			String sql = "SELECT nick FROM registers WHERE nick = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, nick);	
			ResultSet rs = pst.executeQuery();
			
			String ans = null;
			if(rs.next()) {
				System.out.println(rs.getString("nick"));
			}else {
				ans="중복 없음";
			}
			
			PrintWriter out= response.getWriter();
			out.print(ans);
			
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("닉네임 중복검사 에러");
		}
	}

}
