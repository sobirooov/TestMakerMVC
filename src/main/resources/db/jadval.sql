create schema testmaker;
    create table testmaker.questions(id serial primary key, text_value text not null);

create table testmaker.answers(id serial primary key, question_id integer, text_value text not null , is_correct boolean not null default false,
                               CONSTRAINT fk_question
                                   FOREIGN KEY (question_id) REFERENCES testmaker.questions(id)
                                       ON DELETE CASCADE
);

TRUNCATE TABLE answers RESTART IDENTITY CASCADE;
TRUNCATE TABLE questions RESTART IDENTITY CASCADE;

DELETE FROM questions
WHERE id=79;

INSERT INTO testmaker.questions
(id, text_value)
VALUES(1, 'Java dasturlash tili qaysi kompaniya tomonidan yaratilgan?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(2, 'Javada kalit so‘zlardan qaysi biri obyekt yaratish uchun ishlatiladi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(3, 'Javada to‘plamlar (collections) qaysi paketda joylashgan?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(4, 'Javada "int" tipi necha bayt joy egallaydi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(5, 'Java da Exceptionlarni to‘g‘ri ushlash uchun qaysi konstruktsiya ishlatiladi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(6, 'Java dasturida asosiy bajariladigan metod qaysi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(7, 'Java da meros olish (inheritance) qaysi kalit so‘z orqali amalga oshiriladi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(8, 'Java da interfeyslarni amalga oshirish uchun qaysi kalit so‘z ishlatiladi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(9, 'Java da String obyektlari qanday yaratiladi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(10, 'Java da static kalit so‘zining vazifasi nima?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(11, 'Java da polymorphism nima?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(12, 'Java da konstruktor nima uchun ishlatiladi?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(13, 'Java da ArrayList qaysi paketda joylashgan?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(14, 'Javada "==" va ".equals()" farqi nimada?');
INSERT INTO testmaker.questions
(id, text_value)
VALUES(15, 'Java da final kalit so‘zining vazifasi nima?');

INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(1, 1, 'Microsoft', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(2, 1, 'Sun Microsystems', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(3, 1, 'Google', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(4, 1, 'Apple', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(5, 2, 'java.io', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(6, 2, 'java.sql', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(7, 2, 'java.util', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(8, 2, 'java.lang', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(9, 3, 'java.io', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(10, 3, 'java.sql', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(11, 3, 'java.util', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(12, 3, 'java.lang', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(13, 4, '2 bayt', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(14, 4, '4 bayt', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(15, 4, '8 bayt', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(16, 4, '1 bayt', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(17, 5, 'try-catch', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(18, 5, 'do-while', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(19, 5, 'if-else', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(20, 5, 'switch-case', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(21, 6, 'start()', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(22, 6, 'main()', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(23, 6, 'run()', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(24, 6, 'execute()', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(25, 7, 'extends', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(26, 7, 'implements', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(27, 7, 'inherits', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(28, 7, 'super', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(29, 8, 'extends', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(30, 8, 'interface', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(31, 8, 'implements', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(32, 8, 'implements', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(33, 9, 'String s = "text"', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(34, 9, 'String s = new String("text")', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(35, 9, 'String s = text', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(36, 9, 'String s = String(text)', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(37, 10, 'Ozgaruvchi yoki metod obyektga bog‘liq bo‘lishini taminlaydi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(38, 10, 'Ozgaruvchi yoki metod klass darajasida bo‘lishini taminlaydi', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(39, 10, 'Faqat obyekt ichida ishlaydi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(40, 10, 'Faqat metodlar uchun ishlatiladi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(41, 11, 'Bir obyektning bir nechta shaklda ishlay olishi', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(42, 11, 'Faqat bitta obyekt yaratish imkoniyati', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(43, 11, 'Klasslarni takroran yaratish jarayoni', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(44, 11, 'Ozgaruvchilarni final qilish', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(45, 12, 'Metodlarni chaqirish uchun', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(46, 12, 'Obyekt yaratishda boshlang‘ich qiymat berish uchun', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(47, 12, 'Faqat static o‘zgaruvchilarni e’lon qilish uchun', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(48, 12, 'Jarayonni to‘xtatish uchun', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(49, 13, 'java.sql', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(50, 13, 'java.lang', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(51, 13, 'java.util', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(52, 13, 'java.io', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(53, 14, '"==" obyektlarni qiymat bo‘yicha solishtiradi, ".equals()" esa xotira manzili bo‘yicha', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(54, 14, '"==" xotira manzilini solishtiradi, ".equals()" qiymatlarni solishtiradi', true);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(55, 14, 'Ikkalasi ham bir xil ishlaydi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(56, 14, 'Faqat String tipida ishlaydi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(57, 15, 'Klassni meros qilib bo‘lmaydi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(58, 15, 'Metodni override qilib bo‘lmaydi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(59, 15, 'O‘zgaruvchini o‘zgartirib bo‘lmaydi', false);
INSERT INTO testmaker.answers
(id, question_id, text_value, is_correct)
VALUES(60, 15, 'Yuqoridagilarning hammasi to‘g‘ri', true);