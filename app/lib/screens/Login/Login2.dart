import 'package:flutter/material.dart';
class Login2 extends StatefulWidget {
	const Login2({super.key});
	@override
	Login2State createState() => Login2State();
}
class Login2State extends State<Login2> {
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
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															padding: const EdgeInsets.only( top: 55),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 88, left: 29, right: 29),
																		width: double.infinity,
																		child: Text(
																			"BERGABUNG BESAMA KAMI UNTUK PENGALAMAN BERMAIN YANG LEBIH MENARIK",
																			style: TextStyle(
																				color: Color(0xFF0665BD),
																				fontSize: 24,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(35),
																		),
																		margin: const EdgeInsets.only( bottom: 92, left: 13, right: 13),
																		height: 471,
																		width: double.infinity,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(35),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/9qevobvw_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	InkWell(
																		onTap: () => Navigator.of(context).pushNamed('/Login3'),
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0xFF14E584),
																							width: 3,
																						),
																						borderRadius: BorderRadius.circular(16),
																						color: Color(0xFF46027C),
																					),
																					padding: const EdgeInsets.only( top: 10, bottom: 10, left: 51, right: 51),
																					margin: const EdgeInsets.only( bottom: 48),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Get Started",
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