import 'package:flutter_bloc/flutter_bloc.dart';

// ============================================================================
// MARK:  LIST CUBIT
// ============================================================================

/// Base state for list operations
abstract class BlocListState<T> {
  const BlocListState();
}

/// Base state that contains list objects
abstract class BlocListWithObjectState<T> extends BlocListState<T> {
  final List<T> objects;
  const BlocListWithObjectState(this.objects);
}

/// Initial state before any list operation
class BlocListInitState<T> extends BlocListState<T> {}

/// Loading state for initial list fetch
class BlocListLoadingState<T> extends BlocListState<T> {}

/// Success state containing fetched objects
class BlocListDoneState<T> extends BlocListWithObjectState<T> {
  BlocListDoneState(super.objects);
}

/// Loading state for pagination (load more)
class BlocListLoadingMoreState<T> extends BlocListWithObjectState<T> {
  BlocListLoadingMoreState(super.objects);
}

/// Error state for list operations
class BlocListErrorState<T> extends BlocListState<T> {
  final Object? error;
  BlocListErrorState(this.error);
}

/// Abstract cubit for handling list operations with pagination support
abstract class AbstractListCubit<T> extends Cubit<BlocListState<T>> {
  AbstractListCubit() : super(BlocListInitState<T>());

  /// Fetch objects with optional offset for pagination
  Future<List<T>> getObjects({int? offset});

  /// Load initial list of objects
  void load() async {
    try {
      emit(BlocListLoadingState());
      var objects = await getObjects();
      emit(BlocListDoneState(objects));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(BlocListErrorState(error));
    }
  }

  /// Load more objects (pagination)
  void loadMore() async {
    if (state is! BlocListDoneState) return;

    var currentState = state as BlocListWithObjectState<T>;
    List<T> existObjects = currentState.objects;

    try {
      emit(BlocListLoadingMoreState(existObjects));
      var newObjects = await getObjects(offset: existObjects.length);
      var allObject = existObjects + newObjects;
      emit(BlocListDoneState(allObject));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(BlocListErrorState(error));
    }
  }
}

// ============================================================================
// MARK:  DETAIL/READ CUBIT
// ============================================================================

/// Base state for read/detail operations
abstract class BlocReadState<T> {}

/// Initial state before reading
class BlocReadInitState<T> extends BlocReadState<T> {}

/// Loading state while fetching object
class BlocReadLoadingState<T> extends BlocReadState<T> {}

/// Success state containing fetched object
class BlocReadDoneState<T> extends BlocReadState<T> {
  T object;
  BlocReadDoneState(this.object);
}

/// Error state for read operations
class BlocReadErrorState<T> extends BlocReadState<T> {
  final Object? error;
  BlocReadErrorState(this.error);
}

/// Abstract cubit for reading/fetching a single object
abstract class AbstractDetailCubit<T> extends Cubit<BlocReadState<T>> {
  AbstractDetailCubit() : super(BlocReadInitState());

  /// Fetch single object
  Future<T> getObject();

  /// Load the object
  void load() async {
    try {
      emit(BlocReadLoadingState());
      var object = await getObject();
      emit(BlocReadDoneState(object));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(BlocReadErrorState(error));
    }
  }
}

// ============================================================================
// MARK:  CREATE CUBIT
// ============================================================================

/// Base state for create operations
abstract class BlocCreateState<T> {}

/// Initial state before creation
class BlocCreateInitState<T> extends BlocCreateState<T> {}

/// Submitting state while creating object
class BlocCreateSubmittingState<T> extends BlocCreateState<T> {}

/// Success state containing created object
class BlocCreateDoneState<T> extends BlocCreateState<T> {
  T object;
  BlocCreateDoneState(this.object);
}

/// Error state for create operations
class BlocCreateErrorState<T> extends BlocCreateState<T> {
  final Object? error;
  BlocCreateErrorState(this.error);
}

/// Abstract cubit for creating new objects
///
/// Type parameters:
/// - T: The type of object being created
/// - I: The type of input data used to create the object
abstract class AbstractCreateCubit<T, I> extends Cubit<BlocCreateState<T>> {
  AbstractCreateCubit() : super(BlocCreateInitState());

  /// Create object from input
  Future<T> createObject(I input);

  /// Submit creation request
  void submit(I input) async {
    try {
      emit(BlocCreateSubmittingState());
      var object = await createObject(input);
      emit(BlocCreateDoneState(object));
    } catch (error, stackTrace) {
      emit(BlocCreateErrorState(error));
      addError(error, stackTrace);
    }
  }
}

// ============================================================================
// MARK:  UPDATE CUBIT
// ============================================================================

/// Base state for update operations
abstract class BlocUpdateState<T> {}

/// Base state that contains object being updated
abstract class BlocUpdateWithObjectState<T> extends BlocUpdateState<T> {
  T object;
  BlocUpdateWithObjectState(this.object);
}

/// Initial state before update
class BlocUpdateInitState<T> extends BlocUpdateState<T> {}

/// Loading state while fetching object to update
class BlocUpdateLoadingObjectState<T> extends BlocUpdateState<T> {}

/// Ready state with object loaded and ready for update
class BlocUpdateReadyState<T> extends BlocUpdateWithObjectState<T> {
  BlocUpdateReadyState(super.object);
}

/// Submitting state while updating object
class BlocUpdateSubmittingState<T> extends BlocUpdateWithObjectState<T> {
  BlocUpdateSubmittingState(super.object);
}

/// Error state during submission with old object preserved
class BlocUpdateSubmitErrorState<T> extends BlocUpdateWithObjectState<T> {
  final Object? error;
  BlocUpdateSubmitErrorState(super.object, this.error);
}

/// Success state containing both old and new object
class BlocUpdateDoneState<T> extends BlocUpdateWithObjectState<T> {
  T newObject;
  BlocUpdateDoneState(super.oldObject, this.newObject);
}

/// Error state during object loading
class BlocUpdateErrorState<T> extends BlocUpdateState<T> {
  final Object? error;
  BlocUpdateErrorState(this.error);
}

/// Abstract cubit for updating existing objects
///
/// Type parameters:
/// - T: The type of object being updated
/// - I: The type of input data used to update the object
abstract class AbstractUpdateCubit<T, I> extends Cubit<BlocUpdateState<T>> {
  AbstractUpdateCubit() : super(BlocUpdateInitState());

  /// Fetch object to be updated
  Future<T> getObject();

  /// Update object with input
  Future<T> updateObject(I input);

  /// Load object for editing
  void load() async {
    try {
      emit(BlocUpdateLoadingObjectState());
      var object = await getObject();
      emit(BlocUpdateReadyState(object));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(BlocUpdateErrorState(error));
    }
  }

  /// Submit update request
  void submit(I input) async {
    var allowedState =
        state is BlocUpdateReadyState || state is BlocUpdateSubmitErrorState || state is BlocUpdateDoneState;

    if (allowedState == false) return;

    var oldObject = (state as BlocUpdateWithObjectState).object;

    try {
      emit(BlocUpdateSubmittingState(oldObject));
      var newObject = await updateObject(input);
      emit(BlocUpdateDoneState(oldObject, newObject));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(BlocUpdateSubmitErrorState(oldObject, error));
    }
  }
}

// ============================================================================
// MARK:  DELETE CUBIT
// ============================================================================

/// Base state for delete operations
abstract class BlocDeleteState {}

/// Initial state before deletion
class BlocDeleteInitState extends BlocDeleteState {}

/// Loading state while deleting
class BlocDeleteLoadingState extends BlocDeleteState {}

/// Success state after deletion
class BlocDeleteDoneState extends BlocDeleteState {
  BlocDeleteDoneState();
}

/// Error state for delete operations
class BlocDeleteErrorState extends BlocDeleteState {
  final Object? error;
  BlocDeleteErrorState(this.error);
}

/// Abstract cubit for deleting objects
abstract class AbstractDeleteCubit extends Cubit<BlocDeleteState> {
  AbstractDeleteCubit() : super(BlocDeleteInitState());

  /// Delete object
  Future deleteObject();

  /// Execute deletion
  void delete() async {
    try {
      emit(BlocDeleteLoadingState());
      await deleteObject();
      emit(BlocDeleteDoneState());
    } catch (error, stackTrace) {
      emit(BlocDeleteErrorState(error));
      addError(error, stackTrace);
    }
  }
}

// ============================================================================
// MARK:  ACTION CUBIT
// ============================================================================

/// Base state for generic action operations
abstract class BlocActionState<T> {}

/// Initial state before action
class BlocActionInitState<T> extends BlocActionState<T> {}

/// Loading state while performing action
class BlocActionLoadingState<T> extends BlocActionState<T> {}

/// Success state containing action result
class BlocActionDoneState<T> extends BlocActionState<T> {
  T object;
  BlocActionDoneState(this.object);
}

/// Error state for action operations
class BlocActionErrorState<T> extends BlocActionState<T> {
  final Object? error;
  BlocActionErrorState(this.error);
}

/// Abstract cubit for generic actions that return a result
abstract class AbstractActionCubit<T> extends Cubit<BlocActionState<T>> {
  AbstractActionCubit() : super(BlocActionInitState());

  /// Execute action and return result
  Future<T> action();

  /// Submit action request
  void submit() async {
    try {
      emit(BlocActionLoadingState());
      var object = await action();
      emit(BlocActionDoneState(object));
    } catch (error, stackTrace) {
      emit(BlocActionErrorState(error));
      addError(error, stackTrace);
    }
  }
}
