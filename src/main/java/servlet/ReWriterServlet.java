package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import dao.DBcon;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import pojo.BoardView;
import tools.jackson.databind.ObjectMapper;


@WebServlet("/ReWriterServlet")
public class ReWriterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String nick = request.getParameter("nick");
		System.out.println("tjqmffltghcnf"+id+", "+nick);
		
		try {
			Connection con = DBcon.getConnection();
			String sql = "SELECT * FROM boards WHERE b_nick = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, nick);
			
			ResultSet rs = pst.executeQuery();
			ArrayList<BoardView> reB = new ArrayList<>();
			while(rs.next()) {
				BoardView bv = new BoardView();
				bv.setBordno(rs.getString("bordno"));
				bv.setB_nick(rs.getString("b_nick"));
				bv.setTitle(rs.getString("title"));
				bv.setDates(rs.getString("dates"));
				bv.setTexts(rs.getString("texts"));
				System.out.println(bv.toString());
				reB.add(bv);
			}
			
			ObjectMapper mapper = new ObjectMapper();
			PrintWriter out = response.getWriter();
			response.setContentType("application/json; charset=UTF-8");
			mapper.writeValue(out, reB);
			
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("수정 오류");
		}
		
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

}
