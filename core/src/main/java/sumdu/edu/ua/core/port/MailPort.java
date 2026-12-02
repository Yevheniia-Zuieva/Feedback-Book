package sumdu.edu.ua.core.port;
import sumdu.edu.ua.core.domain.BookEntity;

public interface MailPort {
    void sendVerificationEmail(String email, String token);
    void sendNewBookEmail(BookEntity book);
}