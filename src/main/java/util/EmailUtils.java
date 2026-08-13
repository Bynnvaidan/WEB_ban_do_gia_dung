package util;

import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import java.util.Properties;

public class EmailUtils {

    // 🌟 ĐIỀN THÔNG TIN TÀI KHOẢN GMAIL CỦA BẠN VÀO ĐÂY
    private static final String FROM_EMAIL = "phatphgtv00198@gmail.com";
    private static final String APP_PASSWORD = "bfst ohnd uvlt zxoq";

    public static void sendEmail(String toEmail, String subject, String body) throws MessagingException {
        // 1. Cấu hình thông số kết nối tới Server SMTP của Gmail
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        // 2. Đăng nhập vào Gmail bằng cơ chế Xác thực của Jakarta đời mới
        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        });

        // 3. Tạo nội dung Email
        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(FROM_EMAIL));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
        message.setSubject(subject);

        // Gửi email dưới dạng HTML
        message.setContent(body, "text/html; charset=UTF-8");

        // 4. Thực hiện lệnh gửi đi
        Transport.send(message);
    }
}