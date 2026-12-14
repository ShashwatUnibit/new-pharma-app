class SocketKey {
  static const String ping = 'ping';
  static const String pong = 'pong';
  static const String connect = 'connect';
  static const String disconnect = 'disconnect';
  static const String error = 'connect_error';
  static const String noInternet = 'noInternet';

  // Chat Emit keys
  static const String messageSend = 'messageSend';
  static const String readMessage = 'read'; // both sides
  static const String typing = 'typing'; // both sides
  static const String oldMessages = 'oldMessages'; // both sides
  static const String initiateChatSession = 'initiateChatSession';
  static const String updateChatSessionStatus = 'userChatSessionStatusUpdate';
  static const String checkBalance = 'checkUserSessionBalance';

  // Chat Listen keys
  static const String messageReceive = 'messageReceive';
  static const String delivered = 'delivered';
  static const String errorResponse = 'errorResponse';
  static const String sessionInitiated = 'sessionInitiated';
  static const String sessionStatusChanged = 'sessionStatusChanged';
  static const String sessionStatusUpdated = 'sessionStatusUpdated';

  // Call Emit keys
  static const callInitiate = 'call:initiate';
  static const callAccept = 'call:accept';
  static const callEnd = 'call:end';
  static const checkCallBalance = "checkUserCallBalance";
  static const callConnectionState = "call:connection-state";

  // Call Listen keys
  static const callRinging = 'call:ringing';
  static const callAccepted = 'call:accepted';
  static const callAnswer = 'call:answer'; // both
  static const iceCandidate = 'call:ice-candidate'; // both
  static const callEnded = 'call:ended';
  static const callRejected = 'call:rejected';
  static const callInitiated = 'call:initiated';
  static const callIncoming = 'call:incoming';
  static const callOffer = 'call:offer'; // both
  static const callError = 'call:error';
  static const mediaToggle = 'call:media-toggle'; // both
}
