import '/components/funds_card/funds_card_widget.dart';
import '/components/header/header_widget.dart';
import '/components/no_data_comp/no_data_comp_widget.dart';
import '/components/selected_fund_bottom/selected_fund_bottom_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'HomePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 2000,
        ),
      );
      _model.filteredFunds = getJsonField(
        FFAppState().fundData,
        r'''$.funds''',
        true,
      )!
          .toList()
          .cast<dynamic>();
      _model.isLoading = false;
      safeSetState(() {});
    });

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.black,
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                wrapWithModel(
                  model: _model.headerModel,
                  updateCallback: () => safeSetState(() {}),
                  child: HeaderWidget(
                    title: 'Start SIP',
                    onBackClick: () async {},
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 50.0,
                  decoration: BoxDecoration(
                    color: Color(0xFF2A3142),
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Icon(
                          Icons.search_rounded,
                          color: Color(0xFF8A9BA8),
                          size: 24.0,
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _model.textController,
                            focusNode: _model.textFieldFocusNode,
                            onChanged: (_) => EasyDebounce.debounce(
                              '_model.textController',
                              Duration(milliseconds: 2000),
                              () async {
                                _model.filteredItem =
                                    await actions.applySearchAndFilter(
                                  getJsonField(
                                    FFAppState().fundData,
                                    r'''$.funds''',
                                    true,
                                  ),
                                  _model.textController.text,
                                  _model.selectedCategory,
                                );
                                _model.filteredFunds = _model.filteredItem!
                                    .toList()
                                    .cast<dynamic>();
                                safeSetState(() {});

                                safeSetState(() {});
                              },
                            ),
                            autofocus: false,
                            obscureText: false,
                            decoration: InputDecoration(
                              hintText: 'Search mutual funds',
                              hintStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.plusJakartaSans(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF8A9BA8),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.plusJakartaSans(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            validator: _model.textControllerValidator
                                .asValidator(context),
                          ),
                        ),
                      ].divide(SizedBox(width: 12.0)),
                    ),
                  ),
                ),
                Builder(
                  builder: (context) {
                    final categoriesData = getJsonField(
                      FFAppState().fundData,
                      r'''$.categories''',
                    ).toList();

                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: List.generate(categoriesData.length,
                            (categoriesDataIndex) {
                          final categoriesDataItem =
                              categoriesData[categoriesDataIndex];
                          return InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              _model.selectedCategory = getJsonField(
                                categoriesDataItem,
                                r'''$.id''',
                              ).toString();
                              safeSetState(() {});
                              _model.categorisedItem =
                                  await actions.applySearchAndFilter(
                                getJsonField(
                                  FFAppState().fundData,
                                  r'''$.funds''',
                                  true,
                                ),
                                _model.textController.text,
                                _model.selectedCategory,
                              );
                              _model.filteredFunds = _model.categorisedItem!
                                  .toList()
                                  .cast<dynamic>();
                              safeSetState(() {});

                              safeSetState(() {});
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: _model.selectedCategory ==
                                        getJsonField(
                                          categoriesDataItem,
                                          r'''$.id''',
                                        ).toString()
                                    ? FlutterFlowTheme.of(context).primary
                                    : Color(0x2BE0E3E7),
                                borderRadius: BorderRadius.circular(16.0),
                                shape: BoxShape.rectangle,
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 6.0, 20.0, 6.0),
                                child: Text(
                                  getJsonField(
                                    categoriesDataItem,
                                    r'''$.label''',
                                  ).toString(),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.plusJakartaSans(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          );
                        }).divide(SizedBox(width: 12.0)),
                      ),
                    );
                  },
                ),
                Text(
                  'Recommended Funds',
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                        font: GoogleFonts.plusJakartaSans(
                          fontWeight:
                              FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 14.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                      ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      if (!_model.isLoading) {
                        return Container(
                          decoration: BoxDecoration(),
                          child: Builder(
                            builder: (context) {
                              final fundsData = _model.filteredFunds.toList();
                              if (fundsData.isEmpty) {
                                return Center(
                                  child: Container(
                                    width: double.infinity,
                                    height: 300.0,
                                    child: NoDataCompWidget(),
                                  ),
                                );
                              }

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: fundsData.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 12.0),
                                itemBuilder: (context, fundsDataIndex) {
                                  final fundsDataItem =
                                      fundsData[fundsDataIndex];
                                  return InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      _model.selectedFund = fundsDataItem;
                                      safeSetState(() {});
                                      showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.black,
                                        enableDrag: false,
                                        useSafeArea: true,
                                        context: context,
                                        builder: (context) {
                                          return GestureDetector(
                                            onTap: () {
                                              FocusScope.of(context).unfocus();
                                              FocusManager.instance.primaryFocus
                                                  ?.unfocus();
                                            },
                                            child: Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: Container(
                                                height: 140.0,
                                                child: SelectedFundBottomWidget(
                                                  fundName: getJsonField(
                                                    _model.selectedFund,
                                                    r'''$.fundName''',
                                                  ).toString(),
                                                  minInvestment: getJsonField(
                                                    _model.selectedFund,
                                                    r'''$.sip.INR.minAmount''',
                                                  ),
                                                  onClick: () async {
                                                    context.pushNamed(
                                                      SetupSipPageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'sipJSON':
                                                            serializeParam(
                                                          _model.selectedFund,
                                                          ParamType.JSON,
                                                        ),
                                                      }.withoutNulls,
                                                      extra: <String, dynamic>{
                                                        kTransitionInfoKey:
                                                            TransitionInfo(
                                                          hasTransition: true,
                                                          transitionType:
                                                              PageTransitionType
                                                                  .fade,
                                                          duration: Duration(
                                                              milliseconds:
                                                                  300),
                                                        ),
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    child: FundsCardWidget(
                                      key: Key(
                                          'Keyi0a_${fundsDataIndex}_of_${fundsData.length}'),
                                      borderClr: getJsonField(
                                                fundsDataItem,
                                                r'''$.fundId''',
                                              ) ==
                                              getJsonField(
                                                _model.selectedFund,
                                                r'''$.fundId''',
                                              )
                                          ? FlutterFlowTheme.of(context).primary
                                          : Colors.transparent,
                                      fundName: getJsonField(
                                        fundsDataItem,
                                        r'''$.fundName''',
                                      ).toString(),
                                      fundCategory: getJsonField(
                                        fundsDataItem,
                                        r'''$.fundCategory''',
                                      ).toString(),
                                      returns3Y: getJsonField(
                                        fundsDataItem,
                                        r'''$.sip.INR.returns3Y''',
                                      ),
                                      minAmount: getJsonField(
                                        fundsDataItem,
                                        r'''$.sip.INR.returns3Y''',
                                      ),
                                      iconUrl: getJsonField(
                                        fundsDataItem,
                                        r'''$.iconUrl''',
                                      ).toString(),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        );
                      } else {
                        return Align(
                          alignment: AlignmentDirectional(0.0, -1.0),
                          child: Lottie.asset(
                            'assets/jsons/Just_Flow_-_Teal.json',
                            width: 400.0,
                            height: 400.0,
                            fit: BoxFit.contain,
                            animate: true,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ].divide(SizedBox(height: 16.0)),
            ),
          ),
        ),
      ),
    );
  }
}
