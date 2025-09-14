/* --
      LIST OF Enums
      They cannot be created inside a class.
-- */

enum TextSizes { small, medium, large }

enum ImageType { asset, network, memory, file }

enum Titles { mr, mrs, miss, ms }

enum ProposalStatus {
  created('Created'),
  accepted('Accepted'),
  deny('Deny'),
  followup('Follow Up');

  final String value;

  const ProposalStatus(this.value);
}

enum LoanStatus {

  loginQuery('Login Query'),
  underProcess('Login Process'),
  login('Login'),
  sanction('Sanction'),
  creditQuery('Credit Query'),
  rejected('Rejected'),
  disbursementWip('Disbursement WIP'),
  disbursementQuery('Disbursement Query'),
  disbursementDone('Disbursement Done'),
  chequeHandOverDone('Cheque Hand Over Done');

  final String value;

  const LoanStatus(this.value);
}
