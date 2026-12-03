package sumdu.edu.ua.persistence.adapter;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import sumdu.edu.ua.core.domain.BookEntity;
import sumdu.edu.ua.core.domain.CommentEntity;
import sumdu.edu.ua.core.domain.UserEntity;
import sumdu.edu.ua.core.port.CommentRepositoryPort;
import sumdu.edu.ua.persistence.repository.CommentRepository;

import java.util.List;

@Component
public class JpaCommentRepositoryAdapter implements CommentRepositoryPort {

    private final CommentRepository commentRepository;

    @PersistenceContext
    private EntityManager entityManager;

    public JpaCommentRepositoryAdapter(CommentRepository commentRepository) {
        this.commentRepository = commentRepository;
    }

    @Override
    @Transactional
    public void delete(long bookId, long commentId) {
        commentRepository.deleteById(commentId);
    }

    @Override
    @Transactional
    public void addComment(long bookId, long userId, String content) {
        BookEntity book = entityManager.getReference(BookEntity.class, bookId);
        UserEntity user = entityManager.getReference(UserEntity.class, userId);

        CommentEntity comment = new CommentEntity();
        comment.setBook(book);
        comment.setUser(user);
        comment.setText(content);

        commentRepository.save(comment);
    }

    @Override
    public List<CommentEntity> findByBookId(long bookId) {
        return commentRepository.findByBookId(bookId);
    }

    @Override
    public List<CommentEntity> findByUserId(long userId) {
        return commentRepository.findByUserId(userId);
    }
}