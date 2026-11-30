CREATE TABLE public.users (
	id bigserial NOT NULL,
	full_name varchar NOT NULL,
	username varchar NOT NULL,
	"password" varchar NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT users_pk PRIMARY KEY (id),
	CONSTRAINT users_unique UNIQUE (username)
);


CREATE TABLE public.teams (
	id bigserial NOT NULL,
    user_id int4 NOT NULL,
    name varchar NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT teams_pk PRIMARY KEY (id),
	CONSTRAINT teams_users_fk FOREIGN KEY (user_id) REFERENCES public.users(id)
);


CREATE TABLE public.team_user_mapping (
	id bigserial NOT NULL,
    user_id int4 NOT NULL,
    team_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT team_user_mapping_pk PRIMARY KEY (id),
	CONSTRAINT team_user_mapping_users_fk FOREIGN KEY (user_id) REFERENCES public.users(id),
	CONSTRAINT team_user_mapping_teams_fk FOREIGN KEY (team_id) REFERENCES public.teams(id)
);


CREATE TABLE public.tasks (
	id bigserial NOT NULL,
    name varchar NOT NULL,
    description varchar NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT tasks_pk PRIMARY KEY (id)
);


CREATE TABLE public.task_lists (
	id bigserial NOT NULL,
    name varchar NOT NULL,
    owner_user_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT tasks_lists_pk PRIMARY KEY (id),
    CONSTRAINT task_lists_users_fk FOREIGN KEY (owner_user_id) REFERENCES public.users(id)  
);


CREATE TABLE public.task_list_tasks_mapping (
	id bigserial NOT NULL,
    task_list_id int4 NOT NULL,
    task_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT tasks_list_tasks_mapping_pk PRIMARY KEY (id),
    CONSTRAINT tasks_list_tasks_mapping_task_lists_fk FOREIGN KEY (task_list_id) REFERENCES public.task_lists(id),
    CONSTRAINT tasks_list_tasks_mapping_tasks_fk FOREIGN KEY (task_id) REFERENCES public.tasks(id)  
);


CREATE TABLE public.team_task_lists_mapping (
	id bigserial NOT NULL,
    team_id int4 NOT NULL,
    task_list_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT team_task_lists_mapping_pk PRIMARY KEY (id),
    CONSTRAINT team_task_lists_mapping_teams_fk FOREIGN KEY (team_id) REFERENCES public.teams(id),
    CONSTRAINT team_task_lists_mapping_task_lists_fk FOREIGN KEY (task_list_id) REFERENCES public.task_lists(id)
);


CREATE TABLE public.user_tasks_mapping (
	id bigserial NOT NULL,
    user_id int4 NOT NULL,
    task_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT user_tasks_mapping_pk PRIMARY KEY (id),
    CONSTRAINT user_tasks_mapping_users_fk FOREIGN KEY (user_id) REFERENCES public.users(id),
    CONSTRAINT user_tasks_mapping_tasks_fk FOREIGN KEY (task_id) REFERENCES public.tasks(id)
);


CREATE TABLE public.security_roles (
	id bigserial NOT NULL,
    code varchar NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT security_roles_pk PRIMARY KEY (id)
);


CREATE TABLE public.security_role_team_task_lists_mapping (
	id bigserial NOT NULL,
    role_id int4 NOT NULL,
    team_task_lists_mapping_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT security_role_team_task_lists_mapping_pk PRIMARY KEY (id),
    CONSTRAINT security_role_team_task_lists_mapping_security_roles_fk FOREIGN KEY (role_id) REFERENCES public.security_roles(id),
    CONSTRAINT security_role_team_task_lists_mapping_team_task_lists_mapping_fk FOREIGN KEY (team_task_lists_mapping_id) REFERENCES public.team_task_lists_mapping(id)
);



CREATE TABLE public.security_role_users_mapping (
	id bigserial NOT NULL,
    role_id int4 NOT NULL,
    user_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT security_role_users_mapping_pk PRIMARY KEY (id),
    CONSTRAINT security_role_users_mapping_security_roles_fk FOREIGN KEY (role_id) REFERENCES public.security_roles(id),
    CONSTRAINT security_role_users_mapping_users_fk FOREIGN KEY (user_id) REFERENCES public.users(id)
);


CREATE TABLE public.user_tasks_completion (
	id bigserial NOT NULL,
    user_id int4 NOT NULL,
    task_id int4 NOT NULL,
	is_deleted boolean NOT NULL,
	created_time timestamp NOT NULL,
	updated_time timestamp NOT NULL,
	CONSTRAINT user_tasks_completion_pk PRIMARY KEY (id),
    CONSTRAINT user_tasks_completion_users_fk FOREIGN KEY (user_id) REFERENCES public.users(id),
    CONSTRAINT user_tasks_completion_tasks_fk FOREIGN KEY (task_id) REFERENCES public.tasks(id)
);