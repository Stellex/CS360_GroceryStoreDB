create table Buying(
  User_ID int not null,
  Product_ID int not null,
  Quantity int,

primary key (User_ID, Product_ID),
foreign key (User_ID)
  references User (User_ID)
  on delete cascade,
foreign key (Product_ID)
  references Product (Product_ID)
  on delete cascade
);
