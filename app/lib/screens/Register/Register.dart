import 'package:flutter/material.dart';
class Register extends StatefulWidget {
	const Register({super.key});
	@override
	RegisterState createState() => RegisterState();
}
class RegisterState extends State<Register> {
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
											padding: const EdgeInsets.only( top: 30),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													Container(
														decoration: BoxDecoration(
															borderRadius: BorderRadius.circular(35),
														),
														margin: const EdgeInsets.only( bottom: 78, left: 10),
														width: 30,
														height: 30,
														child: ClipRRect(
															borderRadius: BorderRadius.circular(35),
															child: Image.network(
																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/k555azm2_expires_30_days.png",
																fit: BoxFit.fill,
															)
														)
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 76),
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
															margin: const EdgeInsets.only( bottom: 76),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"Create Your Account",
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
																color: Color(0xFF1F222A),
															),
															margin: const EdgeInsets.only( bottom: 20, left: 25, right: 25),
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/5nllqwga_expires_30_days.png",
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
																color: Color(0xFF1F222A),
															),
															padding: const EdgeInsets.only( top: 18, bottom: 18, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 20, left: 26, right: 26),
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/b871wko8_expires_30_days.png",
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
																			borderRadius: BorderRadius.circular(16),
																		),
																		width: 20,
																		height: 20,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(16),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/keyvg6lc_expires_30_days.png",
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
															decoration: BoxDecoration(
																borderRadius: BorderRadius.circular(16),
																color: Color(0xFF1F222A),
															),
															padding: const EdgeInsets.only( top: 18, bottom: 18, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 34, left: 25, right: 25),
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/llhpli8g_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	Text(
																		"Confirm password",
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
																			borderRadius: BorderRadius.circular(16),
																		),
																		width: 20,
																		height: 20,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(16),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/kxmy1dlb_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																]
															),
														),
													),
													InkWell(
														onTap: () => Navigator.of(context).pushNamed('/Register2'),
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
																margin: const EdgeInsets.only( bottom: 150, left: 44, right: 44),
																width: double.infinity,
																child: Column(
																	children: [
																		Text(
																			"Next",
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
																					GestureDetector(
																						onTap: () => Navigator.of(context).pushNamed('/Login3'),
																						child: Text(
																							"Sign in",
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