import 'package:flutter/material.dart';
class Register2 extends StatefulWidget {
	const Register2({super.key});
	@override
	Register2State createState() => Register2State();
}
class Register2State extends State<Register2> {
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				child: Container(
					constraints: const BoxConstraints.expand(),
					color: Color(0xFFFFFFFF),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Expanded(
								child: IntrinsicHeight(
									child: Container(
										decoration: BoxDecoration(
											borderRadius: BorderRadius.circular(35),
											color: Color(0xFF090F4C),
										),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											padding: const EdgeInsets.only( top: 35),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													Container(
														decoration: BoxDecoration(
															borderRadius: BorderRadius.circular(35),
														),
														margin: const EdgeInsets.only( bottom: 48, left: 9),
														width: 30,
														height: 30,
														child: ClipRRect(
															borderRadius: BorderRadius.circular(35),
															child: Image.network(
																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/6p9m2zbj_expires_30_days.png",
																fit: BoxFit.fill,
															)
														)
													),
													Container(
														margin: const EdgeInsets.only( bottom: 16, left: 27),
														child: Text(
															"Check your inbox",
															style: TextStyle(
																color: Color(0xFFFFFFFF),
																fontSize: 32,
																fontWeight: FontWeight.bold,
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 45, left: 30),
														child: Text(
															"we have sent you a verification code by email",
															style: TextStyle(
																color: Color(0xFFFFFFFF),
																fontSize: 15,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 45),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 8),
																						child: Text(
																							"Ismail@gmail.com",
																							style: TextStyle(
																								color: Color(0xFF9D01B7),
																								fontSize: 20,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						width: 38,
																						height: 28,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/yh15svwi_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 35, left: 27, right: 27),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					border: Border.all(
																						color: Color(0xFFF7B124),
																						width: 2,
																					),
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF46027C),
																				),
																				padding: const EdgeInsets.only( top: 59),
																				margin: const EdgeInsets.only( right: 19),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Container(
																							width: 31,
																							height: 31,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/wvh2lqbg_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					]
																				),
																			),
																		),
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					border: Border.all(
																						color: Color(0xFFF7B124),
																						width: 2,
																					),
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF46027C),
																				),
																				padding: const EdgeInsets.only( top: 59),
																				margin: const EdgeInsets.only( right: 19),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Container(
																							width: 31,
																							height: 31,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/zvwh7q93_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					]
																				),
																			),
																		),
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					border: Border.all(
																						color: Color(0xFFF7B124),
																						width: 2,
																					),
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF46027C),
																				),
																				padding: const EdgeInsets.only( top: 59),
																				margin: const EdgeInsets.only( right: 19),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Container(
																							width: 31,
																							height: 31,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/c11r7ylj_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					]
																				),
																			),
																		),
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					border: Border.all(
																						color: Color(0xFFF7B124),
																						width: 2,
																					),
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF46027C),
																				),
																				padding: const EdgeInsets.only( top: 59),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Container(
																							width: 31,
																							height: 31,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/608g9l76_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					]
																				),
																			),
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 116),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"Resend again",
																		style: TextStyle(
																			color: Color(0xFF9D01B7),
																			fontSize: 15,
																			fontWeight: FontWeight.bold,
																		),
																	),
																]
															),
														),
													),
													InkWell(
														onTap: () => Navigator.of(context).pushNamed('/Register3'),
														child: IntrinsicHeight(
															child: Container(
																decoration: BoxDecoration(
																	border: Border.all(
																		color: Color(0xFF14E584),
																		width: 3,
																	),
																	borderRadius: BorderRadius.circular(16),
																),
																padding: const EdgeInsets.symmetric(vertical: 8),
																margin: const EdgeInsets.only( bottom: 224, left: 44, right: 44),
																width: double.infinity,
																child: Column(
																	children: [
																		Text(
																			"Verif email",
																			style: TextStyle(
																				color: Color(0xFFFFFFFF),
																				fontSize: 24,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	]
																),
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 48),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 11),
																						child: Text(
																							"Already have an account?",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 14,
																							),
																						),
																					),
																					Text(
																						"Sign in",
																						style: TextStyle(
																							color: Color(0xFF01B763),
																							fontSize: 14,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																]
															),
														),
													),
												],
											)
										),
									),
								),
							),
						],
					),
				),
			),
		);
	}
}