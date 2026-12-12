create table if not exists user(
    id integer primary key autoincrement,
    username text not null unique,
    password text not null
);

create table if not exists drop_table(
    id integer primary key autoincrement,
    created timestamp not null default current_timestamp,
    path text not null,
    data text not null
);
