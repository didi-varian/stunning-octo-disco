// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ReturnCloudFunctionStruct extends FFFirebaseStruct {
  ReturnCloudFunctionStruct({
    String? code,
    String? message,
    bool? success,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _code = code,
        _message = message,
        _success = success,
        super(firestoreUtilData);

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  // "success" field.
  bool? _success;
  bool get success => _success ?? false;
  set success(bool? val) => _success = val;

  bool hasSuccess() => _success != null;

  static ReturnCloudFunctionStruct fromMap(Map<String, dynamic> data) =>
      ReturnCloudFunctionStruct(
        code: data['code'] as String?,
        message: data['message'] as String?,
        success: data['success'] as bool?,
      );

  static ReturnCloudFunctionStruct? maybeFromMap(dynamic data) => data is Map
      ? ReturnCloudFunctionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'code': _code,
        'message': _message,
        'success': _success,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
        'message': serializeParam(
          _message,
          ParamType.String,
        ),
        'success': serializeParam(
          _success,
          ParamType.bool,
        ),
      }.withoutNulls;

  static ReturnCloudFunctionStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ReturnCloudFunctionStruct(
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
        message: deserializeParam(
          data['message'],
          ParamType.String,
          false,
        ),
        success: deserializeParam(
          data['success'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'ReturnCloudFunctionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReturnCloudFunctionStruct &&
        code == other.code &&
        message == other.message &&
        success == other.success;
  }

  @override
  int get hashCode => const ListEquality().hash([code, message, success]);
}

ReturnCloudFunctionStruct createReturnCloudFunctionStruct({
  String? code,
  String? message,
  bool? success,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ReturnCloudFunctionStruct(
      code: code,
      message: message,
      success: success,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ReturnCloudFunctionStruct? updateReturnCloudFunctionStruct(
  ReturnCloudFunctionStruct? returnCloudFunction, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    returnCloudFunction
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addReturnCloudFunctionStructData(
  Map<String, dynamic> firestoreData,
  ReturnCloudFunctionStruct? returnCloudFunction,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (returnCloudFunction == null) {
    return;
  }
  if (returnCloudFunction.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && returnCloudFunction.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final returnCloudFunctionData =
      getReturnCloudFunctionFirestoreData(returnCloudFunction, forFieldValue);
  final nestedData =
      returnCloudFunctionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      returnCloudFunction.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getReturnCloudFunctionFirestoreData(
  ReturnCloudFunctionStruct? returnCloudFunction, [
  bool forFieldValue = false,
]) {
  if (returnCloudFunction == null) {
    return {};
  }
  final firestoreData = mapToFirestore(returnCloudFunction.toMap());

  // Add any Firestore field values
  returnCloudFunction.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getReturnCloudFunctionListFirestoreData(
  List<ReturnCloudFunctionStruct>? returnCloudFunctions,
) =>
    returnCloudFunctions
        ?.map((e) => getReturnCloudFunctionFirestoreData(e, true))
        .toList() ??
    [];
