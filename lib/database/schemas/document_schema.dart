import 'package:tostore/tostore.dart';

const documentSchema = TableSchema(
  name: 'documents',
  primaryKeyConfig: PrimaryKeyConfig(name: 'id', type: PrimaryKeyType.none),
  fields: [
    FieldSchema(
      name: 'title',
      type: DataType.text,
      nullable: false,
      minLength: 1,
    ),
    FieldSchema(
      name: 'category',
      type: DataType.text,
      nullable: false,
      createIndex: true,
    ),
    FieldSchema(name: 'filePath', type: DataType.text, nullable: false),
    FieldSchema(name: 'fileName', type: DataType.text, nullable: false),
    FieldSchema(name: 'fileType', type: DataType.text, nullable: false),
    FieldSchema(name: 'fileSize', type: DataType.integer, nullable: false),
    FieldSchema(name: 'documentNumber', type: DataType.text, nullable: true),
    FieldSchema(name: 'issueDate', type: DataType.datetime, nullable: true),
    FieldSchema(
      name: 'expiryDate',
      type: DataType.datetime,
      nullable: true,
      createIndex: true,
    ),
    FieldSchema(
      name: 'reminderEnabled',
      type: DataType.boolean,
      nullable: false,
      defaultValue: true,
    ),
    FieldSchema(name: 'createdAt', type: DataType.datetime, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.datetime, nullable: false),
  ],
);
