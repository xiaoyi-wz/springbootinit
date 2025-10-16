CREATE TABLE IF NOT EXISTS archive
    (
    id                       bigint auto_increment comment '主键id'
        primary key,
    stu_no                   varchar(32)       not null comment '学生学号',
    src_province_id          int               null comment '档案来源省份id（用于排序）',
    src_province             varchar(20)       null comment '档案来源省份',
    src_city                 varchar(20)       null comment '档案来源城市',
    src_detail_address       varchar(100)      null comment '档案来源的具体地址(区、街道等)',
    transfer_in_time         datetime          null comment '档案转入时间',
    dest_province_id         int               null comment '档案去向省份id(用于排序)',
    dest_province            varchar(20)       null comment '档案去向省份',
    dest_city                varchar(20)       null comment '档案去向城市',
    dest_detail_address      varchar(100)      null comment '档案去向的具体地址(区、街道等)',
    transfer_out_time        datetime          null comment '档案转出时间',
    build_status             tinyint default 0 not null comment '建档状态（0：未建档 1：已建档）',
    dest_registration_status tinyint default 0 not null comment '去向登记状态（0：未登记 1：已登记）',
    is_all_registered        tinyint default 0 not null comment '必须档案条目是否完全登记（0 否，1 是）',
    deleted                  tinyint default 0 not null comment '逻辑删除标识（0未删除 1已删除）',
    update_user              varchar(32)       null comment '更新用户',
    update_time              datetime          null comment '更新时间',
    create_user              varchar(32)       not null comment '创建用户',
    create_time              datetime          not null comment '创建时间',
    constraint archive_pk
        unique (stu_no)
)
    comment '学生档案表';

create table IF NOT EXISTS archive_entry
(
    archive_id   bigint            not null comment '学生档案id',
    stu_no       varchar(32)       not null comment '学生学号',
    entry_id     bigint            not null comment '档案条目id',
    entry_name   varchar(100)      not null comment '条目名称',
    is_necessary tinyint           not null comment '条目是否必须（0 否，1 是）',
    status       tinyint default 0 not null comment '档案条目登记状态（0 未登记 1已登记）'
)
    comment '档案-条目关系表';

create table IF NOT EXISTS entry
(
    id           bigint auto_increment comment '主键id'
        primary key,
    name         varchar(100)      not null comment '档案条目名称',
    apply_all    tinyint           not null comment '是否适用全部专业（0 否 1是）',
    is_necessary tinyint default 0 not null comment '是否必须（0 否，1 是）',
    enabled      tinyint default 1 not null comment '是否启用（0 否，1 是）',
    deleted      tinyint default 0 not null comment '逻辑删除标识（0未删除 1已删除）',
    update_user  varchar(32)       null comment '更新用户',
    update_time  datetime          null comment '更新时间',
    create_user  varchar(32)       not null comment '创建用户',
    create_time  datetime          not null comment '创建时间'
)
    comment '条目表';

create table IF NOT EXISTS entry_spec
(
    entry_id  bigint       not null comment '条目id',
    spec_code varchar(32)  not null comment '专业码',
    spec_name varchar(128) null comment '专业名称'
)
    comment '条目-专业关系表';

create table IF NOT EXISTS region
(
    id        int auto_increment comment '主键id'
        primary key,
    name      varchar(50) not null comment '省、市名称',
    layer     int         null comment '层级',
    parent_id int         null,
    constraint region_pk_2
        unique (name)
);

create table IF NOT EXISTS staff_role
(
    staff_no  varchar(32) not null comment '职工号',
    role_no   varchar(32) not null comment '角色编码',
    role_name varchar(50) not null comment '角色名'
)
    comment '职工-角色关联表';

create table IF NOT EXISTS task
(
    id          bigint auto_increment comment '主键id'
        primary key,
    name        varchar(50)              not null comment '任务名称',
    type        tinyint                  not null comment '任务类型(0 收集任务 1去向登记任务)',
    grade       varchar(20)              not null comment '年级',
    start_time  datetime                 not null comment '起始时间',
    end_time    datetime                 not null comment '结束时间',
    deleted     tinyint  default 0       not null comment '逻辑删除标识（0未删除 1已删除）',
    update_user varchar(32)              null comment '更新用户id',
    update_time datetime                 null comment '更新时间',
    create_user varchar(32)              not null comment '创建用户id',
    create_time datetime default (now()) not null comment '创建时间'
)
    comment '档案收集/去向登记任务表';

create table IF NOT EXISTS tdwd_class_info
(
    class_no        varchar(32)  not null comment '班号'
        primary key,
    class_name      varchar(128) null comment '班级名称',
    spec_code       varchar(32)  null comment '专业码',
    spec_name       varchar(128) null comment '专业名称',
    grade_no        varchar(4)   null comment '所在年级',
    unit_no         varchar(32)  null comment '单位号',
    unit_name       varchar(128) null comment '单位名称',
    conslr_staff_no varchar(32)  null comment '辅导员号',
    constraint tdwd_class_info_pk
        unique (class_no)
)
    comment '班级基本信息表';

create table IF NOT EXISTS tdwd_spec_info
(
    spec_code varchar(32)  not null comment '专业码'
        primary key,
    spec_name varchar(128) null comment '专业名称',
    unit_no   varchar(32)  null comment '学院号'
)
    comment '专业信息表';

create table IF NOT EXISTS tdwd_staff_info
(
    staff_no   varchar(32) not null comment '教工号'
        primary key,
    unit_no    varchar(32) null comment '单位号',
    staff_name varchar(32) null comment '姓名',
    constraint tdwd_staff_info_pk
        unique (staff_no)
)
    comment '教职工基本信息表';

create table IF NOT EXISTS tdwd_stu_info
(
    stu_no     varchar(32)  not null comment '学号'
        primary key,
    stu_name   varchar(64)  null comment '姓名',
    class_no   varchar(32)  null comment '所在班号',
    class_name varchar(128) null comment '班级名称',
    grade_no   varchar(4)   null comment '所在年级',
    coll_no    varchar(32)  null comment '院系所号',
    coll_name  varchar(128) null comment '学院名称',
    spec_code  varchar(32)  null comment '专业码',
    spec_name  varchar(128) null comment '专业名称',
    constraint tdwd_stu_info_pk
        unique (stu_no)
)
    comment '学生基本信息表';

create table IF NOT EXISTS tdwd_unit_info
(
    unit_no    varchar(32)  null comment '单位号',
    unit_name  varchar(128) null comment '单位名称',
    unit_order int          null comment '单位排序',
    constraint tdwd_unit_info_pk
        unique (unit_no)
)
    comment '学院单位信息表';

create table IF NOT EXISTS  tpub_dim_class
(
    dim_class      varchar(255) null,
    dim_name       varchar(200) null,
    sum_layer      int          null,
    dim_value      varchar(500) null,
    dim_layer      int          null,
    prev_dim_value varchar(500) null
)
    row_format = DYNAMIC;