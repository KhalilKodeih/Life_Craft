import 'package:tostore/tostore.dart';

const growthSchema = TableSchema(
  name: 'growth',
  primaryKeyConfig: PrimaryKeyConfig(name: 'id', type: PrimaryKeyType.none),
  fields: [FieldSchema(name: 'payload', type: DataType.text, nullable: false)],
);
