package com.dkbeauty.util;

import com.dkbeauty.model.Appointment;
import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;

import java.io.ByteArrayOutputStream;

public class InvoiceGenerator {
    public static byte[] generateInvoice(Appointment ap) {
        try (ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
            Document doc = new Document();
            PdfWriter.getInstance(doc, baos);
            doc.open();
            doc.add(new Paragraph("Facture DKbeauty"));
            doc.add(new Paragraph("ID RDV: " + ap.getId()));
            doc.add(new Paragraph("Client: " + ap.getClient().getName()));
            doc.add(new Paragraph("Service: " + ap.getService().getName()));
            doc.add(new Paragraph("Date: " + ap.getStartDateTime().toString()));
            doc.add(new Paragraph("Durée (min): " + ap.getDurationMinutes()));
            doc.add(new Paragraph("Prix: " + ap.getService().getPrice() + " TND"));
            doc.close();
            return baos.toByteArray();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
