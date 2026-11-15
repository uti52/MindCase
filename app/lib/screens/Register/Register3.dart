import 'package:flutter/material.dart';
class Register3 extends StatefulWidget {
	const Register3({super.key});
	@override
	Register3State createState() => Register3State();
}
class Register3State extends State<Register3> {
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
															color: Color(0xCC15172B),
															padding: const EdgeInsets.only( top: 267),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(35),
																		),
																		margin: const EdgeInsets.only( bottom: 75, left: 94),
																		width: 191,
																		height: 191,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(35),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/ekbsVV0IC3/vlj51ltx_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 370),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Text(
																						"Verification success",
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