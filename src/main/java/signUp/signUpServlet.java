package signUp;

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


@WebServlet("/signUpServlet")
public class signUpServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("회원등록 서블릿 호출");
		String id = request.getParameter("id");
		String pw = request.getParameter("pw");;
		String nick = request.getParameter("nick");;
		System.out.println(id + ", "+ pw +", " + nick);
		
		try {
			Connection con = DBcon.getConnection();
			String sql = "INSERT INTO registers VALUES (?, ?, ?)";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, id);
			pst.setString(2, pw);
			pst.setString(3, nick);
			pst.executeUpdate();
			
			response.sendRedirect("login.jsp");
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("회원등록실패");
		}
	}

}
