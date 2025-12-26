import '/backend/schema/enums/enums.dart';
import '/component/button_next/button_next_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'personalization_widget.dart' show PersonalizationWidget;
import 'package:flutter/material.dart';

class PersonalizationModel extends FlutterFlowModel<PersonalizationWidget> {
  ///  Local state fields for this page.

  bool dailyConversation = false;

  bool workOrBusiness = false;

  bool travelAbroad = false;

  bool justForFun = false;

  bool friendlyAndCasual = false;

  bool professionalAndFocused = false;

  bool funAndSpontaneous = false;

  bool fiveMinsPerDay = false;

  bool tenMinsPerDay = false;

  bool fifteenMinsPerDay = false;

  bool twentyMinsPerDay = false;

  List<PersonalizationMainReason> personalizationReason = [];
  void addToPersonalizationReason(PersonalizationMainReason item) =>
      personalizationReason.add(item);
  void removeFromPersonalizationReason(PersonalizationMainReason item) =>
      personalizationReason.remove(item);
  void removeAtIndexFromPersonalizationReason(int index) =>
      personalizationReason.removeAt(index);
  void insertAtIndexInPersonalizationReason(
          int index, PersonalizationMainReason item) =>
      personalizationReason.insert(index, item);
  void updatePersonalizationReasonAtIndex(
          int index, Function(PersonalizationMainReason) updateFn) =>
      personalizationReason[index] = updateFn(personalizationReason[index]);

  List<PersonalizationTeacherStyle> personalizationTeacherStyle = [];
  void addToPersonalizationTeacherStyle(PersonalizationTeacherStyle item) =>
      personalizationTeacherStyle.add(item);
  void removeFromPersonalizationTeacherStyle(
          PersonalizationTeacherStyle item) =>
      personalizationTeacherStyle.remove(item);
  void removeAtIndexFromPersonalizationTeacherStyle(int index) =>
      personalizationTeacherStyle.removeAt(index);
  void insertAtIndexInPersonalizationTeacherStyle(
          int index, PersonalizationTeacherStyle item) =>
      personalizationTeacherStyle.insert(index, item);
  void updatePersonalizationTeacherStyleAtIndex(
          int index, Function(PersonalizationTeacherStyle) updateFn) =>
      personalizationTeacherStyle[index] =
          updateFn(personalizationTeacherStyle[index]);

  List<PersonalizationDailyGoal> personalizationDailyGoal = [];
  void addToPersonalizationDailyGoal(PersonalizationDailyGoal item) =>
      personalizationDailyGoal.add(item);
  void removeFromPersonalizationDailyGoal(PersonalizationDailyGoal item) =>
      personalizationDailyGoal.remove(item);
  void removeAtIndexFromPersonalizationDailyGoal(int index) =>
      personalizationDailyGoal.removeAt(index);
  void insertAtIndexInPersonalizationDailyGoal(
          int index, PersonalizationDailyGoal item) =>
      personalizationDailyGoal.insert(index, item);
  void updatePersonalizationDailyGoalAtIndex(
          int index, Function(PersonalizationDailyGoal) updateFn) =>
      personalizationDailyGoal[index] =
          updateFn(personalizationDailyGoal[index]);

  ///  State fields for stateful widgets in this page.

  // Model for buttonNext component.
  late ButtonNextModel buttonNextModel;

  @override
  void initState(BuildContext context) {
    buttonNextModel = createModel(context, () => ButtonNextModel());
  }

  @override
  void dispose() {
    buttonNextModel.dispose();
  }
}
