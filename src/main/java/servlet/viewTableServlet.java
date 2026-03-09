package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import dao.DBcon;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import pojo.ViewIndex;
import tools.jackson.databind.ObjectMapper;


@WebServlet("/viewTableServlet")
public class viewTableServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		try {
			System.out.println("DB연결");
			Connection con = DBcon.getConnection();
			Statement st = con.createStatement();
			String sql = "SELECT  TO_CHAR(b.bordno) bordno ,b_nick, title, COUNT(comm) count, dates "
					+ "FROM boards b "
					+ "LEFT JOIN comments c "
					+ "ON b.bordno = c.bordno "
					+ "GROUP BY b.bordno,b_nick,title,dates "
					+ "ORDER BY b.bordno ";
			
			ResultSet rs = st.executeQuery(sql);
			
			ArrayList<ViewIndex> list = new ArrayList<>();
			
			while (rs.next()) {
				ViewIndex vt = new ViewIndex();
				vt.setBordno(rs.getString("bordno"));
				vt.setB_nick(rs.getString("b_nick"));
				vt.setTitle(rs.getString("title"));
				vt.setCount(rs.getString("count"));
				vt.setDates(rs.getString("dates"));
				list.add(vt);
				System.out.println(vt.toString());
			}
			ObjectMapper mapper = new ObjectMapper();
			PrintWriter out = response.getWriter();
			response.setContentType("application/json; charset=UTF-8");
			mapper.writeValue(out, list);
			
		}catch(Exception e){
			System.out.println("DB연결문제");
			e.printStackTrace();
		}
		

	}


}
