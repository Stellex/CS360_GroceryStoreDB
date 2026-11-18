create table Buying(
  User_ID unique not null,
  Product_ID unique not null,
  Quantity int,

primary key (User_ID, Product_ID),
foreign key (User_ID)
  references User (User_ID)
  on delete cascade,
foreign key (Product_ID)
  references Product (Product_ID)
  on delete cascade
);
