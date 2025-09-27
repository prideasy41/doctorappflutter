import 'package:bloc/bloc.dart';
import 'package:eazydoctor/screens/captcha/bloc/captcha_event.dart';

import '../model/captcha_resp.dart';
import '../service/captcha_service.dart';
import 'captcha_state.dart';

class CaptchaBloc extends Bloc<CaptchaEvent, CaptchaState> {
  final CaptchaService captchaService;

  CaptchaBloc(this.captchaService) : super(const CaptchaInitial()) {
    on<FetchCaptchaEvent>(F_loadCaptchaApi);
  }

  Future<void> F_loadCaptchaApi(
    FetchCaptchaEvent event,
    Emitter<CaptchaState> emit,
  ) async {
    emit(const CaptchaLoading());
    try {
      final Resp_Captcha resp_captcha = await captchaService.F_loadcaptach();


      if (resp_captcha.captchid.isNotEmpty) {

        final String cleanedBase64 = resp_captcha.image.split(',').last;

        emit(CaptchaLoaded(cleanedBase64, resp_captcha.captchid));
      } else {
        emit(CaptchaFailure("Error loading CAPTCHA"));
      }
    } catch (e) {
      emit(CaptchaFailure(e.toString()));
    }
  }
}
