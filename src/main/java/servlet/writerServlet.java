package servlet;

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
import jakarta.servlet.http.HttpSession;


@WebServlet("/writerServlet")
public class writerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String title = request.getParameter("title");
		String texts = request.getParameter("texts");
		System.out.println(title);
		//세션에 저장된값을 불러오는 문장 
		HttpSession session = request.getSession();
		
		String nick = (String) session.getAttribute("nick");
		
		System.out.println(nick);
		
		try {
			Connection con = DBcon.getConnection();
			
			String sql = "INSERT INTO boards "
					+ "values "
					+ "('T' || LPAD(t_seq.nextVal,3,0), ?, ?, ?, SYSDATE)";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, nick);
			pst.setString(2, title);
			pst.setString(3, texts);
			
			pst.executeUpdate();
			response.sendRedirect("index.jsp");
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			System.out.println("DB-ERROR");
		}
	
	}

}
