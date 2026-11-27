create table score (
	num int primary key,
	name varchar(20),
	kor int,
	eng int,
	math int
);

insert into score values (2, '이순신', 65, 75, 85);

create table webhard (
	num int auto_increment primary key,
	fname varchar(80),
	ftime varchar(20),
	fsize int
);

create table board (
	num int auto_increment primary key,
	writer varchar(20),
	title varchar(60),
	content text,
	regtime varchar(20),
	hits int
);

insert into board values
	(1, '홍길동', '글1', '글의 내용1', '2017-07-30 10:10:11', 0),
	(2, '이순신', '글2', '글의 내용2', '2017-07-30 10:10:12', 0),
	(3, '강감찬', '글3', '글의 내용3', '2017-07-30 10:10:13', 0),
	(4, '김수로', '글4', '글의 내용4', '2017-07-30 10:10:14', 0),
	(5, '장길산', '글5', '글의 내용5', '2017-07-30 10:10:15', 0),
	(6, '김수로', '글6', '글의 내용6', '2017-07-30 10:10:16', 0),
	(7, '홍길동', '글7', '글의 내용7', '2017-07-30 10:10:17', 0),
	(8, '이순신', '글8', '글의 내용8', '2017-07-30 10:10:18', 0);
