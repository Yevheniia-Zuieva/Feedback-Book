<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Підтвердження реєстрації</title>
</head>
<body style="font-family: Arial, sans-serif; line-height: 1.6; color: #333;">
    <h2>Підтвердження облікового запису</h2>
    <p>Вітаємо, <strong>${email}</strong>!</p>
    <p>Для завершення реєстрації та активації вашого профілю у каталозі книг перейдіть за посиланням нижче:</p>
    <p style="margin: 20px 0;">
        <a href="${confirmUrl}" 
           style="background-color: #28a745; color: #ffffff; padding: 10px 20px; text-decoration: none; border-radius: 5px;">
            Підтвердити акаунт
        </a>
    </p>
    <p style="font-size: 12px; color: #777;">
        Якщо кнопка не працює, скопіюйте це посилання у браузер:<br>
        <a href="${confirmUrl}">${confirmUrl}</a>
    </p>
</body>
</html>