/// The life of a form submission, shared by every form cubit.
enum SubmitStatus {
  idle,
  submitting,
  success,
  failure
  ;

  bool get isSubmitting => this == submitting;
}
