import 'package:tostore/tostore.dart';

const documentCategorySchema = TableSchema(
  name: 'document_categories',
  primaryKeyConfig: PrimaryKeyConfig(name: 'id', type: PrimaryKeyType.none),
  fields: [
    FieldSchema(
      name: 'name',
      type: DataType.text,
      nullable: false,
      minLength: 1,
    ),
    FieldSchema(
      name: 'normalizedName',
      type: DataType.text,
      nullable: false,
      minLength: 1,
      createIndex: true,
    ),
    FieldSchema(name: 'createdAt', type: DataType.datetime, nullable: false),
  ],
);
