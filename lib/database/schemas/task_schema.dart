import 'package:tostore/tostore.dart';

const taskSchema = TableSchema(
  name: 'tasks',

  primaryKeyConfig: PrimaryKeyConfig(name: 'id', type: PrimaryKeyType.none),

  fields: [
    FieldSchema(
      name: 'title',
      type: DataType.text,
      nullable: false,
      minLength: 1,
    ),

    FieldSchema(name: 'description', type: DataType.text, nullable: true),

    FieldSchema(name: 'priority', type: DataType.text, nullable: false),

    FieldSchema(name: 'category', type: DataType.text, nullable: false),

    FieldSchema(
      name: 'dueDate',
      type: DataType.datetime,
      nullable: false,
      createIndex: true,
    ),

    FieldSchema(name: 'dueTime', type: DataType.text, nullable: true),

    FieldSchema(
      name: 'reminder',
      type: DataType.boolean,
      nullable: false,
      defaultValue: true,
    ),

    FieldSchema(
      name: 'isCompleted',
      type: DataType.boolean,
      nullable: false,
      defaultValue: false,
    ),

    // COMPLETION TIMESTAMP
    FieldSchema(
      name: 'completedAt',
      type: DataType.datetime,
      nullable: true,
      createIndex: true,
    ),
  ],
);
