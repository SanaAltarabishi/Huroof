// import '../error/failure.dart';

// /// بديل بسيط عن Either/dartz - بدون أي مكتبة توليد كود.
// /// كل UseCase و Repository بيرجع Result<T> بدل ما يرمي Exception مباشرة،
// /// هيك الـ Cubit بيتعامل مع حالة نجاح/فشل بشكل صريح وواضح.
// sealed class Result<T> {
//   const Result();

//   R fold<R>({
//     required R Function(Failure failure) onFailure,
//     required R Function(T data) onSuccess,
//   }) {
//     final self = this;
//     if (self is ResultSuccess<T>) return onSuccess(self.data);
//     if (self is ResultFailure<T>) return onFailure(self.failure);
//     throw StateError('Unknown Result subtype');
//   }

//   bool get isSuccess => this is ResultSuccess<T>;
// }

// class ResultSuccess<T> extends Result<T> {
//   final T data;
//   const ResultSuccess(this.data);
// }

// class ResultFailure<T> extends Result<T> {
//   final Failure failure;
//   const ResultFailure(this.failure);
// }
