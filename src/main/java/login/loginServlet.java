package login;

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


@WebServlet("/loginServlet")
public class loginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// DB연결하고 일치하는 정보를 검색한다. 
		//있으면 로그인 정보 닉네임을 세션에 저장하고 회원전용기능을 사용할수있게 해야한다.
		String id = request.getParameter("id");
		String pw = request.getParameter("pw");
		System.out.println(id+", "+pw);
		
		
		try {
			Connection con = DBcon.getConnection();
			
			String sql = "SELECT nick, id FROM registers WHERE id = ? AND pw = ? ";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1,id);
			pst.setString(2,pw);
			ResultSet rs = pst.executeQuery();
			String nick = null;
			String ids = null;
			while(rs.next()) {
				System.out.println(rs.getString("nick"));
				nick = rs.getString("nick");
				System.out.println(nick);
				ids = rs.getString("id");
				System.out.println(ids);
				
				request.getSession().setAttribute("id", ids);
				request.getSession().setAttribute("nick", nick);
			
			}
			PrintWriter out = response.getWriter();
			out.print(nick);
			
			
		} catch (ClassNotFoundException | SQLException e) {
			
			e.printStackTrace();
			System.out.println("DB 로그인 에러");
		}
	
	}

}
