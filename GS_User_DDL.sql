CREATE TABLE GS_User (
	user_id INTEGER GENERATED ALWAYS AS IDENTITY,
	user_name VarChar(20),

	PRIMARY KEY (user_id)
);