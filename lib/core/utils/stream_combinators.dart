import 'dart:async';

/// Combines two streams emitting whenever either updates once both have emitted.
Stream<R> combineLatest2<A, B, R>(
  Stream<A> streamA,
  Stream<B> streamB,
  R Function(A a, B b) combiner,
) {
  late StreamController<R> controller;
  StreamSubscription<A>? subA;
  StreamSubscription<B>? subB;

  A? latestA;
  B? latestB;
  var hasA = false;
  var hasB = false;

  void emitIfReady() {
    if (hasA && hasB && !controller.isClosed) {
      controller.add(combiner(latestA as A, latestB as B));
    }
  }

  controller = StreamController<R>(
    onListen: () {
      subA = streamA.listen((v) {
        latestA = v;
        hasA = true;
        emitIfReady();
      }, onError: controller.addError);
      subB = streamB.listen((v) {
        latestB = v;
        hasB = true;
        emitIfReady();
      }, onError: controller.addError);
    },
    onCancel: () async {
      await Future.wait([
        if (subA != null) subA!.cancel(),
        if (subB != null) subB!.cancel(),
      ]);
    },
  );

  return controller.stream;
}

/// Combines three streams emitting whenever any updates once all have emitted.
Stream<R> combineLatest3<A, B, C, R>(
  Stream<A> streamA,
  Stream<B> streamB,
  Stream<C> streamC,
  R Function(A a, B b, C c) combiner,
) {
  late StreamController<R> controller;
  StreamSubscription<A>? subA;
  StreamSubscription<B>? subB;
  StreamSubscription<C>? subC;

  A? latestA;
  B? latestB;
  C? latestC;
  var hasA = false;
  var hasB = false;
  var hasC = false;

  void emitIfReady() {
    if (hasA && hasB && hasC && !controller.isClosed) {
      controller.add(combiner(latestA as A, latestB as B, latestC as C));
    }
  }

  controller = StreamController<R>(
    onListen: () {
      subA = streamA.listen((v) {
        latestA = v;
        hasA = true;
        emitIfReady();
      }, onError: controller.addError);
      subB = streamB.listen((v) {
        latestB = v;
        hasB = true;
        emitIfReady();
      }, onError: controller.addError);
      subC = streamC.listen((v) {
        latestC = v;
        hasC = true;
        emitIfReady();
      }, onError: controller.addError);
    },
    onCancel: () async {
      await Future.wait([
        if (subA != null) subA!.cancel(),
        if (subB != null) subB!.cancel(),
        if (subC != null) subC!.cancel(),
      ]);
    },
  );

  return controller.stream;
}

/// Combines four streams emitting whenever any updates once all have emitted.
Stream<R> combineLatest4<A, B, C, D, R>(
  Stream<A> streamA,
  Stream<B> streamB,
  Stream<C> streamC,
  Stream<D> streamD,
  R Function(A a, B b, C c, D d) combiner,
) {
  late StreamController<R> controller;
  StreamSubscription<A>? subA;
  StreamSubscription<B>? subB;
  StreamSubscription<C>? subC;
  StreamSubscription<D>? subD;

  A? latestA;
  B? latestB;
  C? latestC;
  D? latestD;
  var hasA = false;
  var hasB = false;
  var hasC = false;
  var hasD = false;

  void emitIfReady() {
    if (hasA && hasB && hasC && hasD && !controller.isClosed) {
      controller.add(
        combiner(latestA as A, latestB as B, latestC as C, latestD as D),
      );
    }
  }

  controller = StreamController<R>(
    onListen: () {
      subA = streamA.listen((v) {
        latestA = v;
        hasA = true;
        emitIfReady();
      }, onError: controller.addError);
      subB = streamB.listen((v) {
        latestB = v;
        hasB = true;
        emitIfReady();
      }, onError: controller.addError);
      subC = streamC.listen((v) {
        latestC = v;
        hasC = true;
        emitIfReady();
      }, onError: controller.addError);
      subD = streamD.listen((v) {
        latestD = v;
        hasD = true;
        emitIfReady();
      }, onError: controller.addError);
    },
    onCancel: () async {
      await Future.wait([
        if (subA != null) subA!.cancel(),
        if (subB != null) subB!.cancel(),
        if (subC != null) subC!.cancel(),
        if (subD != null) subD!.cancel(),
      ]);
    },
  );

  return controller.stream;
}
