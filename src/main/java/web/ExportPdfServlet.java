package web;

import dao.PretDAO;
import dao.ClientDAO;
import model.Pret;
import model.Client;
import service.PredictionService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

public class ExportPdfServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private PretDAO pretDAO = new PretDAO();
    private ClientDAO clientDAO = new ClientDAO();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            int idClient = Integer.parseInt(req.getParameter("idClient"));
            Client c = clientDAO.findById(idClient);
            List<Pret> prets = pretDAO.findByClient(idClient);

            resp.setContentType("application/pdf");
            resp.setHeader("Content-Disposition",
                    "attachment; filename=portefeuille_client_" + idClient + ".pdf");

            Document doc = new Document();
            PdfWriter.getInstance(doc, resp.getOutputStream());
            doc.open();

            Font title = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 16);
            Font normal = FontFactory.getFont(FontFactory.HELVETICA, 11);

            doc.add(new Paragraph("PORTFEUILLE CLIENT", title));
            doc.add(new Paragraph(" "));
            doc.add(new Paragraph("Client ID : " + c.getIdClient(), normal));
            doc.add(new Paragraph("Ville : " + c.getVille(), normal));
            doc.add(new Paragraph("Revenu : " + c.getRevenu(), normal));
            doc.add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(5);
            table.setWidthPercentage(100);

            table.addCell("Type");
            table.addCell("Taux");
            table.addCell("Durée");
            table.addCell("Mensualité");
            table.addCell("Risque");

            PredictionService ps = new PredictionService();

            for (Pret p : prets) {
                table.addCell(p.getType());
                table.addCell(String.valueOf(p.getTaux()));
                table.addCell(String.valueOf(p.getDuree()));
                table.addCell(String.valueOf(p.getMensualite()));
                table.addCell(
                    ps.risquePret(c.getRevenu(), p.getMensualite(), p.getDuree())
                );
            }

            doc.add(table);

            double score = pretDAO.calculScoreClient(idClient, c.getRevenu());
            doc.add(new Paragraph("\nScore global du client : " + score));

            doc.add(new Paragraph("\n\nSignature Banque"));
            doc.add(new Paragraph("LOUA Pépé Marcel"));

            doc.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
