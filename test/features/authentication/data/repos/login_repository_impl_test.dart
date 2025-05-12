import 'package:flutter_test/flutter_test.dart';

// class MockDio extends Mock implements Dio {}

void main() {
  // late LoginRepositoryImpl loginRepositoryImpl;
  // late MockDio dio;

  setUp(() {
    // dio = MockDio();
    // loginRepositoryImpl = LoginRepositoryImpl(loginService: LoginService(dio));
  });
//   group(
//     'LoginRepositoryImpl -',
//     () {
//       group(
//         "loginAsParent -",
//         () {
//           test(
//             'Given Parent enters parent@demo.com then we should have a valid response and token',
//             () async {
//               var fakeResponse = {
//                 "data": {
//                   "id": 1,
//                   "name": "Cognineu User",
//                   "email": "parent@demo.com",
//                   "email_verified_at": null,
//                   "gender": null,
//                   "gender_localed": "users.gender.",
//                   "birthdate": null,
//                   "unread_notifications_count": 0,
//                   "image":
//                       "https://www.gravatar.com/avatar/8d638154f87ccd5ce0429abdb3e862e7?d=mm",
//                   "type": "parent",
//                   "type_localed": "users.types.parent",
//                   "completed_profile": false,
//                   "last_activity_at": null,
//                   "created_at": "2025-05-02 14:59",
//                   "created_at_formatted": "0 seconds ago"
//                 },
//                 "token": "1|YjTwAQuVeNJodkhAUfDHqrsoMfsQtf3iHArrh9bYa9462b8a"
//               };

//               LoginAsParentRequestBody requestBody =
//                   LoginAsParentRequestBody(userName: "parent@demo.com");
//               when(
//                 () => dio.post(
//                   "${AppStrings.baseUrl}${AppStrings.kParentEndPoint}/${AppStrings.kLoginEndPoint}",
//                   data: requestBody.toJson(),
//                 ),
//               ).thenAnswer(
//                 (_) async {
//                   return Response(
//                     data: fakeResponse,
//                     requestOptions: RequestOptions(),
//                   );
//                 },
//               );
//      ApiResult<ParentModel>result =          await loginRepositoryImpl.loginAsParent(requestBody);
// result.when(success: (data) {
// ParentModel  parent= paren
//   expect(
//   , "1|YjTwAQuVeNJodkhAUfDHqrsoMfsQtf3iHArrh9bYa9462b8a");
// }, failure: failure)
//             },
//           );
//         },
//       );
//     },
//   );
}
