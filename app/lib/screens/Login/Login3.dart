import 'package:flutter/material.dart';
class Login3 extends StatefulWidget {
	const Login3({super.key});
	@override
	Login3State createState() => Login3State();
}
class Login3State extends State<Login3> {
	String textField1 = '';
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
											padding: const EdgeInsets.only( top: 27),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													Container(
														decoration: BoxDecoration(
															borderRadius: BorderRadius.circular(35),
														),
														margin: const EdgeInsets.only( bottom: 81, left: 11),
														width: 30,
														height: 30,
														child: ClipRRect(
															borderRadius: BorderRadius.circular(35),
															child: Image.network(
																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/rvtg9mog_expires_30_days.png",
																fit: BoxFit.fill,
															)
														)
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 41),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"MindCase",
																		style: TextStyle(
																			color: Color(0xFF9D01B7),
																			fontSize: 60,
																			fontWeight: FontWeight.bold,
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 35),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"Login to Your Account",
																		style: TextStyle(
																			color: Color(0xFFFFFFFF),
																			fontSize: 32,
																			fontWeight: FontWeight.bold,
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																borderRadius: BorderRadius.circular(16),
																color: Color(0x33787878),
															),
															margin: const EdgeInsets.only( bottom: 20, left: 26, right: 26),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(16),
																		),
																		margin: const EdgeInsets.only( left: 20, right: 12),
																		width: 20,
																		height: 20,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(16),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/gf2fj5mr_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				alignment: Alignment.center,
																				margin: const EdgeInsets.only( right: 4),
																				width: double.infinity,
																				child: TextField(
																					style: TextStyle(
																						color: Color(0xFF9E9E9E),
																						fontSize: 14,
																					),
																					onChanged: (value) { 
																						setState(() { textField1 = value; });
																					},
																					decoration: InputDecoration(
																						hintText: "Email",
																						isDense: true,
																						contentPadding: const EdgeInsets.symmetric(vertical: 18),
																						border: InputBorder.none,
																						focusedBorder: InputBorder.none,
																						filled: false,
																					),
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
															decoration: BoxDecoration(
																borderRadius: BorderRadius.circular(16),
																color: Color(0x33787878),
															),
															padding: const EdgeInsets.only( top: 18, bottom: 18, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 32, left: 26, right: 26),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(16),
																		),
																		margin: const EdgeInsets.only( right: 12),
																		width: 20,
																		height: 20,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(16),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/jh7yp2ev_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	Text(
																		"Password",
																		style: TextStyle(
																			color: Color(0xFF9E9E9E),
																			fontSize: 14,
																		),
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(35),
																		),
																		width: 16,
																		height: 14,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(35),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/qzr1zgdr_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 35),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							border: Border.all(
																								color: Color(0xFF01B763),
																								width: 3,
																							),
																							borderRadius: BorderRadius.circular(8),
																						),
																						margin: const EdgeInsets.only( right: 10),
																						width: 24,
																						height: 24,
																						child: SizedBox(),
																					),
																					Text(
																						"Ingatkan saya",
																						style: TextStyle(
																							color: Color(0xFFFFFFFF),
																							fontSize: 16,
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
													InkWell(
														onTap: () { print('Pressed'); },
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
																margin: const EdgeInsets.only( bottom: 36, left: 31, right: 31),
																width: double.infinity,
																child: Column(
																	children: [
																		Text(
																			"Sign in",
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
															margin: const EdgeInsets.only( bottom: 36, left: 46, right: 46),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: Container(
																			color: Color(0x69FFFFFF),
																			margin: const EdgeInsets.only( right: 10),
																			height: 2,
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Expanded(
																		child: Container(
																			margin: const EdgeInsets.only( right: 12),
																			width: double.infinity,
																			child: Text(
																				"Or continue with",
																				style: TextStyle(
																					color: Color(0xFFFFFFFF),
																					fontSize: 15,
																					fontWeight: FontWeight.bold,
																				),
																				textAlign: TextAlign.center,
																			),
																		),
																	),
																	Expanded(
																		child: Container(
																			color: Color(0x69FFFFFF),
																			height: 2,
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																]
															),
														),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																padding: const EdgeInsets.symmetric(vertical: 10),
																margin: const EdgeInsets.only( bottom: 29, left: 40),
																child: Row(
																	children: [
																		IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					margin: const EdgeInsets.only( right: 34),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Container(
																								width: 80,
																								height: 80,
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/zm2xp6zh_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							),
																							Text(
																								"Google",
																								style: TextStyle(
																									color: Color(0xFFFFFFFF),
																									fontSize: 20,
																									fontWeight: FontWeight.bold,
																									decoration: TextDecoration.underline,
																								),
																							),
																						]
																					),
																				),
																			),
																		),
																		IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					margin: const EdgeInsets.only( right: 35),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Container(
																								width: 80,
																								height: 80,
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/fczvro8o_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							),
																							Text(
																								"Facebook",
																								style: TextStyle(
																									color: Color(0xFFFFFFFF),
																									fontSize: 20,
																									fontWeight: FontWeight.bold,
																									decoration: TextDecoration.underline,
																								),
																							),
																						]
																					),
																				),
																			),
																		),
																		IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							width: 80,
																							height: 80,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/xddilqc8_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Github",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 20,
																								fontWeight: FontWeight.bold,
																								decoration: TextDecoration.underline,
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
																						margin: const EdgeInsets.only( right: 10),
																						child: Text(
																							"Don’t have an account?",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 14,
																							),
																						),
																					),
																					GestureDetector(
																						onTap: () => Navigator.of(context).pushNamed('/Register'),
																						child: Text(
																							"Sign up",
																							style: TextStyle(
																								color: Color(0xFF01B763),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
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