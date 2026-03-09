package comments;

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
import pojo.CommView;
import tools.jackson.databind.ObjectMapper;


@WebServlet("/commDelServlet")
public class commDelServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("삭제 서블릿 호출");
		String c_no = request.getParameter("c_no");
		System.out.println(c_no);
		String bordno = request.getParameter("bordno");
		System.out.println(bordno);
		
		try {
			Connection con = DBcon.getConnection();
		
			String sql = "DELETE FROM comments WHERE c_no = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, c_no);
			pst.executeUpdate();
			//---삭제 실행--
			//---답장--
			String sql2 = "SELECT * FROM comments WHERE bordno=? ORDER BY c_no";
			PreparedStatement pst2 = con.prepareStatement(sql2);
			pst2.setString(1, bordno);
			
			ArrayList<CommView> list = new ArrayList<>();
			
			ResultSet rs2 = pst2.executeQuery();
			while (rs2.next()) {
				CommView cv = new CommView();
				cv.setC_no(rs2.getString("c_no"));
				cv.setBordno(rs2.getString("bordno"));
				cv.setComm(rs2.getString("comm"));
				cv.setC_nick(rs2.getString("c_nick"));
				System.out.println(cv.toString());
				list.add(cv);
			}			
			
			ObjectMapper mapper = new ObjectMapper();
			PrintWriter out = response.getWriter();
			response.setContentType("application/json; charset = UTF-8");
			mapper.writeValue(out, list);
			//--------
			
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
			System.out.println("삭제 에러");
		}
	
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
