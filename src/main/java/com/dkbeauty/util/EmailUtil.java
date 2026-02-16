package com.dkbeauty.util;

import com.dkbeauty.model.Appointment;
import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

import java.util.Properties;

public class EmailUtil {
    private static final String SMTP_HOST = System.getenv().getOrDefault("SMTP_HOST", "smtp.example.com");
    private static final String SMTP_USER = System.getenv().getOrDefault("SMTP_USER", "you@example.com");
    private static final String SMTP_PASS = System.getenv().getOrDefault("SMTP_PASS", "password");
    private static final String SMTP_PORT = System.getenv().getOrDefault("SMTP_PORT", "587");

    public static void sendConfirmation(String to, Appointment ap) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SMTP_USER, SMTP_PASS);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(SMTP_USER));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
            message.setSubject("Confirmation de rendez-vous DKbeauty");
            String body = String.format("Bonjour %s,\n\nVotre rendez-vous pour \"%s\" est confirmé le %s avec %s.\n\nMerci,\nDKbeauty",
                    ap.getClient().getName(),
                    ap.getService().getName(),
                    ap.getStartDateTime().toString(),
                    ap.getEmployee().getName());
            message.setText(body);
            Transport.send(message);
        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }
}
