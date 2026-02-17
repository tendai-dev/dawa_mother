import 'dart:async';

import 'package:dawa_mom/navbar/appointments/appointment_details/appointment_details_widget.dart';
import 'package:dawa_mom/navbar/profile/profile_widget.dart';
import 'package:dawa_mom/navbar/week/week_widget.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/booking_bottom_sheet/booking_bottom_sheet_widget.dart';
import '/components/no_appointments_comp/no_appointments_comp_widget.dart';
import '/components/no_pregnancy_data_comp/no_pregnancy_data_comp_widget.dart';
import '/components/shimmer/shimmer_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'home_model.dart';
export 'home_model.dart';
import 'dart:math' as math;

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'Home';
  static String routePath = '/home';

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> with TickerProviderStateMixin {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {});

    animationsMap.addAll({
      'textOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 600.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'textOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 450.0.ms,
            duration: 600.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 1050.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'rowOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 1200.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'rowOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 1200.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        applyInitialState: true,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 900.0.ms,
            duration: 600.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 1500.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'containerOnActionTriggerAnimation': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(1.0, 1.0),
            end: Offset(1.02, 1.02),
          ),
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: Offset(1.02, 1.02),
            end: Offset(1.0, 1.0),
          ),
        ],
      ),
      'buttonOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 1000.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return StreamBuilder<List<MotherRecord>>(
      stream: queryMotherRecord(
        queryBuilder: (motherRecord) => motherRecord.where(
          'user_Id',
          isEqualTo: currentUserReference,
        ),
        singleRecord: true,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<MotherRecord> homeMotherRecordList = snapshot.data!;
        final homeMotherRecord =
            homeMotherRecordList.isNotEmpty ? homeMotherRecordList.first : null;

        // Set motherRef in app state based on logged-in user's mother record
        if (homeMotherRecord != null && FFAppState().motherRef != homeMotherRecord.reference) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            FFAppState().motherRef = homeMotherRecord.reference;
          });
        }

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(70.0),
              child: AppBar(
                backgroundColor:
                    FlutterFlowTheme.of(context).secondaryBackground,
                automaticallyImplyLeading: false,
                title: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(ProfileWidget.routeName);
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100.0),
                            child: Image.asset(
                              'assets/images/Frame_41.png',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Hi, ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: FlutterFlowTheme.of(context).primaryText,
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              TextSpan(
                                text: valueOrDefault<String>(
                                  homeMotherRecord?.name,
                                  'Joshua',
                                ),
                                style: TextStyle(
                                  color: FlutterFlowTheme.of(context).primaryText,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.0,
                                  fontFamily: 'Poppins',
                                ),
                              )
                            ],
                            style: TextStyle(
                              fontSize: 18.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 10.0)),
                    ),
                    // Animated AI Doctor Icon
                    _AnimatedDoctorIcon(
                      onTap: () {
                        _showAIChatModal(context, homeMotherRecord);
                      },
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_forward,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      // Show confirmation dialog
                      bool? confirmLogout = await showDialog<bool>(
                        context: context,
                        builder: (alertDialogContext) {
                          return AlertDialog(
                            title: Text('Logout'),
                            content: Text('Are you sure you want to log out?'),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(alertDialogContext, false),
                                child: Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(alertDialogContext, true),
                                child: Text(
                                  'Logout',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          );
                        },
                      );

                      if (confirmLogout == true) {
                        // Sign out from Firebase authentication
                        GoRouter.of(context).prepareAuthEvent();
                        await authManager.signOut();
                        GoRouter.of(context).clearRedirectLocation();

                        // Redirect to login page
                        context.goNamedAuth(
                          'Login',
                          context.mounted,
                          extra: <String, dynamic>{
                            kTransitionInfoKey: TransitionInfo(
                              hasTransition: true,
                              transitionType: PageTransitionType.fade,
                            ),
                          },
                        );
                      }
                    },
                  ),
                ],
                centerTitle: false,
                toolbarHeight: 70.0,
                elevation: 0.0,
              ),
            ),
            body: SafeArea(
              top: true,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 20.0),
                      child: Text(
                        dateTimeFormat("yMMMd", getCurrentTimestamp),
                        style: FlutterFlowTheme.of(context).titleLarge.copyWith(
                              letterSpacing: 0.0,
                              fontFamily: 'Poppins',
                            ),
                      ).animateOnPageLoad(
                          animationsMap['textOnPageLoadAnimation1']!),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Next Appointment',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.0,
                              fontFamily: 'Poppins',
                            ),
                          ).animateOnPageLoad(
                              animationsMap['textOnPageLoadAnimation2']!),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: StreamBuilder<List<EncounterRecord>>(
                                  stream: queryEncounterRecord(
                                    queryBuilder: (encounterRecord) =>
                                        encounterRecord
                                            .where(
                                              'mother_id',
                                              isEqualTo: FFAppState().motherRef,
                                            )
                                            .where(
                                              'status',
                                              isEqualTo: 'scheduled',
                                            ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return ShimmerWidget();
                                    }
                                    List<EncounterRecord>
                                        containerEncounterRecordList =
                                        snapshot.data!;
                                    final containerEncounterRecord =
                                        containerEncounterRecordList.isNotEmpty
                                            ? containerEncounterRecordList.first
                                            : null;

                                    return Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          if (!(containerEncounterRecord !=
                                              null))
                                            Expanded(
                                              child: wrapWithModel(
                                                model: _model
                                                    .noAppointmentsCompModel,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child:
                                                    NoAppointmentsCompWidget(),
                                              ),
                                            ),
                                          if (containerEncounterRecord != null)
                                            Expanded(
                                              child:
                                                  StreamBuilder<DoctorRecord>(
                                                stream: DoctorRecord.getDocument(
                                                    containerEncounterRecord
                                                        .doctorId!),
                                                builder: (context, snapshot) {
                                                  // Customize what your widget looks like when it's loading.
                                                  if (!snapshot.hasData) {
                                                    return ShimmerWidget();
                                                  }

                                                  final containerDoctorRecord =
                                                      snapshot.data!;

                                                  return InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                        AppointmentDetailsWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'encounterDets':
                                                              serializeParam(
                                                            containerEncounterRecord
                                                                .reference,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    },
                                                    child: Container(
                                                      constraints:
                                                          BoxConstraints(
                                                        maxWidth: 400.0,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .alternate,
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding: EdgeInsets.all(
                                                            16.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                // LEFT SIDE (Avatar + Name)
                                                                Expanded(
                                                                  child: Row(
                                                                    children: [
                                                                      Container(
                                                                        width: 30.0,
                                                                        height: 30.0,
                                                                        clipBehavior: Clip.antiAlias,
                                                                        decoration: const BoxDecoration(
                                                                          shape: BoxShape.circle,
                                                                        ),
                                                                        child: Image.asset(
                                                                          'assets/images/app_logo_2.png',
                                                                          fit: BoxFit.cover,
                                                                        ),
                                                                      ),
                                                                      const SizedBox(width: 8),

                                                                      // 🔑 THIS IS THE IMPORTANT PART
                                                                      Expanded(
                                                                        child: Text(
                                                                          containerDoctorRecord.name,
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: const TextStyle(
                                                                            letterSpacing: 0.0,
                                                                            fontWeight: FontWeight.w600,
                                                                            fontFamily: 'Poppins',
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),

                                                                const SizedBox(width: 10),

                                                                // RIGHT SIDE (Status badge)
                                                                Container(
                                                                  decoration: BoxDecoration(
                                                                    color: valueOrDefault<Color>(
                                                                      () {
                                                                        if (containerEncounterRecord.status == 'completed') {
                                                                          return const Color(0xFF2DAC5C);
                                                                        } else if (containerEncounterRecord.status == 'canceled') {
                                                                          return FlutterFlowTheme.of(context).error;
                                                                        } else {
                                                                          return FlutterFlowTheme.of(context).warning;
                                                                        }
                                                                      }(),
                                                                      FlutterFlowTheme.of(context).accent2,
                                                                    ),
                                                                    borderRadius: BorderRadius.circular(8.0),
                                                                  ),
                                                                  child: Padding(
                                                                    padding: const EdgeInsets.all(8.0),
                                                                    child: Text(
                                                                      valueOrDefault<String>(
                                                                        containerEncounterRecord.status,
                                                                        'Pending',
                                                                      ),
                                                                      style: TextStyle(
                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                        letterSpacing: 0.0,
                                                                        fontWeight: FontWeight.w500,
                                                                        fontFamily: 'Poppins',
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),

                                                            Divider(
                                                              thickness: 1.0,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .alternate,
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .calendar_month_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  size: 24.0,
                                                                ),
                                                                RichText(
                                                                  textScaler: MediaQuery.of(
                                                                          context)
                                                                      .textScaler,
                                                                  text:
                                                                      TextSpan(
                                                                    children: [
                                                                      TextSpan(
                                                                        text: dateTimeFormat(
                                                                            "MMMMEEEEd",
                                                                            containerEncounterRecord.date!),
                                                                        style: TextStyle(
                                                                          color: FlutterFlowTheme.of(context).primaryText,
                                                                          letterSpacing: 0.0,
                                                                          fontWeight: FontWeight.w600,
                                                                          fontFamily: 'Poppins',
                                                                        ),
                                                                      ),
                                                                      TextSpan(
                                                                        text:
                                                                            ' - ',
                                                                        style:
                                                                            TextStyle(),
                                                                      ),
                                                                      TextSpan(
                                                                        text: containerEncounterRecord
                                                                            .time,
                                                                        style:
                                                                            TextStyle(),
                                                                      )
                                                                    ],
                                                                    style: TextStyle(
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontFamily:
                                                                          'Poppins',
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ).animateOnPageLoad(animationsMap[
                                                      'containerOnPageLoadAnimation1']!);
                                                },
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 12.0, 0.0, 0.0),
                        child: Text(
                          'What to expect',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontSize: 14.0,
                            fontFamily: 'Poppins',
                          ),
                        ).animateOnPageLoad(
                            animationsMap['textOnPageLoadAnimation3']!),
                      ),
                    ),
                    StreamBuilder<List<FirstEncounterRecord>>(
                      stream: queryFirstEncounterRecord(
                        queryBuilder: (firstEncounterRecord) =>
                            firstEncounterRecord.where(
                          'mother_Id',
                          isEqualTo: FFAppState().motherRef,
                        ),
                        singleRecord: true,
                      ),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return Container(
                            width: double.infinity,
                            child: ShimmerWidget(),
                          );
                        }
                        List<FirstEncounterRecord>
                            containerFirstEncounterRecordList = snapshot.data!;
                        final containerFirstEncounterRecord =
                            containerFirstEncounterRecordList.isNotEmpty
                                ? containerFirstEncounterRecordList.first
                                : null;

                        return Container(
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          child: Stack(
                            children: [
                              if (containerFirstEncounterRecord != null)
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 10.0, 16.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            functions.nextWeek(
                                                        -3,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!)) <=
                                                    0
                                                ? '.'
                                                : functions
                                                    .nextWeek(
                                                        -3,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!))
                                                    .toString(),
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                      context)
                                                  .secondaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            functions.nextWeek(
                                                        -2,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!)) <=
                                                    0
                                                ? '.'
                                                : functions
                                                    .nextWeek(
                                                        -2,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!))
                                                    .toString(),
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                      context)
                                                  .secondaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            functions.nextWeek(
                                                        -1,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!)) <=
                                                    0
                                                ? '.'
                                                : functions
                                                    .nextWeek(
                                                        -1,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!))
                                                    .toString(),
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                      context)
                                                  .secondaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Container(
                                            width: 50.0,
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                functions
                                                    .calculateGestationalAgeInWeeks(
                                                        containerFirstEncounterRecord
                                                            .lnmp!)
                                                    .toString(),
                                                style: TextStyle(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontFamily: 'Poppins',
                                                ),
                                              ),
                                            ),
                                          ),
                                          Text(
                                            functions.nextWeek(
                                                        1,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!)) >
                                                    40
                                                ? '.'
                                                : functions
                                                    .nextWeek(
                                                        1,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!))
                                                    .toString(),
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                      context)
                                                  .secondaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            functions.nextWeek(
                                                        2,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!)) >
                                                    40
                                                ? '.'
                                                : functions
                                                    .nextWeek(
                                                        2,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!))
                                                    .toString(),
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                      context)
                                                  .secondaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            functions.nextWeek(
                                                        3,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!)) >
                                                    40
                                                ? '.'
                                                : functions
                                                    .nextWeek(
                                                        3,
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!))
                                                    .toString(),
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                      context)
                                                  .secondaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                        ],
                                      ).animateOnPageLoad(animationsMap[
                                          'rowOnPageLoadAnimation1']!),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 16.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                if (functions
                                                        .calculateGestationalAgeInWeeks(
                                                            containerFirstEncounterRecord
                                                                .lnmp!) ==
                                                    0) {
                                                  context.pushNamed(
                                                    WeekWidget.routeName,
                                                    queryParameters: {
                                                      'week': serializeParam(
                                                        1,
                                                        ParamType.int,
                                                      ),
                                                    }.withoutNulls,
                                                  );
                                                } else {
                                                  context.pushNamed(
                                                    WeekWidget.routeName,
                                                    queryParameters: {
                                                      'week': serializeParam(
                                                        functions
                                                            .calculateGestationalAgeInWeeks(
                                                                containerFirstEncounterRecord
                                                                    .lnmp!),
                                                        ParamType.int,
                                                      ),
                                                    }.withoutNulls,
                                                  );
                                                }
                                              },
                                              child: Container(
                                                width: 350.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          16.0),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(16.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                'Week',
                                                                style: TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryBackground,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontFamily:
                                                                      'Poppins',
                                                                ),
                                                              ),
                                                              Text(
                                                                functions
                                                                    .calculateGestationalAgeInWeeks(
                                                                        containerFirstEncounterRecord
                                                                            .lnmp!)
                                                                    .toString(),
                                                                style: TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 24.0,
                                                                  fontFamily:
                                                                      'Poppins',
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                'Trimester',
                                                                style: TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryBackground,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontFamily:
                                                                      'Poppins',
                                                                ),
                                                              ),
                                                              Text(
                                                                functions
                                                                    .calculateTrimester(
                                                                        functions
                                                                            .calculateGestationalAgeInWeeks(containerFirstEncounterRecord.lnmp!))
                                                                    .toString(),
                                                                style: TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 24.0,
                                                                  fontFamily:
                                                                      'Poppins',
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ]
                                            .divide(SizedBox(width: 12.0))
                                            .addToStart(SizedBox(width: 16.0))
                                            .addToEnd(SizedBox(width: 16.0)),
                                      ).animateOnPageLoad(animationsMap[
                                          'rowOnPageLoadAnimation2']!),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          if (animationsMap[
                                                  'containerOnActionTriggerAnimation'] !=
                                              null) {
                                            await animationsMap[
                                                    'containerOnActionTriggerAnimation']!
                                                .controller
                                                .forward(from: 0.0);
                                          }
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 60.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .alternate,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(10.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Icon(
                                                  Icons.stroller,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  size: 30.0,
                                                ),
                                                RichText(
                                                  textScaler:
                                                      MediaQuery.of(context)
                                                          .textScaler,
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: 'Due date:',
                                                        style: TextStyle(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontFamily: 'Poppins',
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: dateTimeFormat(
                                                            "yMMMd",
                                                            containerFirstEncounterRecord
                                                                .estimatedDueDate!),
                                                        style: TextStyle(
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontFamily: 'Poppins',
                                                        ),
                                                      )
                                                    ],
                                                    style: TextStyle(
                                                      fontSize: 16.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontFamily: 'Poppins',
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      )
                                          .animateOnPageLoad(animationsMap[
                                              'containerOnPageLoadAnimation2']!)
                                          .animateOnActionTrigger(
                                            animationsMap[
                                                'containerOnActionTriggerAnimation']!,
                                          ),
                                    ),
                                  ],
                                ),
                              Container(
                                decoration: BoxDecoration(),
                                child: Visibility(
                                  visible:
                                      !(containerFirstEncounterRecord != null),
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: wrapWithModel(
                                      model: _model.noPregnancyDataCompModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: NoPregnancyDataCompWidget(
                                        parameter1:
                                            !(containerFirstEncounterRecord !=
                                                null),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 20.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  _model.appointmentFound =
                                      await queryEncounterRecordOnce(
                                    queryBuilder: (encounterRecord) =>
                                        encounterRecord
                                            .where(
                                              'mother_id',
                                              isEqualTo: FFAppState().motherRef,
                                            )
                                            .where(
                                              'status',
                                              isEqualTo: 'scheduled',
                                            ),
                                    singleRecord: true,
                                  ).then((s) => s.firstOrNull);
                                  if (_model.appointmentFound != null) {
                                    await showDialog(
                                      context: context,
                                      builder: (alertDialogContext) {
                                        return AlertDialog(
                                          title: Text(
                                              'Cannot schedule multiple appointments'),
                                          content: Text(
                                              'You currently have an appointment scheduled. Please cancel or fulfil the appointment to book another'),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(
                                                      alertDialogContext),
                                              child: Text('Ok'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  } else {
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      enableDrag: false,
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
                                            child: BookingBottomSheetWidget(),
                                          ),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  }

                                  safeSetState(() {});
                                },
                                text: 'Schedule Appointment',
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 0.0, 24.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).primary,
                                  textStyle: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    letterSpacing: 0.0,
                                    fontFamily: 'Poppins',
                                  ),
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ).animateOnPageLoad(
                                  animationsMap['buttonOnPageLoadAnimation']!),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ].addToStart(SizedBox(height: 15.0)),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Function to show AI Chat Modal
  void _showAIChatModal(BuildContext context, MotherRecord? motherRecord) {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: AIChatModal(
              userPhoneNumber: motherRecord?.phoneNumber ?? '+1234567890',
              userName: motherRecord?.name ?? 'User',
            ),
          ),
        );
      },
    );
  }
}

// Animated AI Doctor Icon Widget with onTap callback
class _AnimatedDoctorIcon extends StatefulWidget {
  final VoidCallback onTap;

  const _AnimatedDoctorIcon({required this.onTap});

  @override
  State<_AnimatedDoctorIcon> createState() => _AnimatedDoctorIconState();
}

class _AnimatedDoctorIconState extends State<_AnimatedDoctorIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: SizedBox(
        width: 40.0,
        height: 40.0,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer glow rings
            _buildGlowRing(delay: 0.0),
            _buildGlowRing(delay: 0.3),
            _buildGlowRing(delay: 0.6),

            // Bouncing doctor icon
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final bounceValue = math.sin(_controller.value * 2 * 3.14159) * 3;
                return Transform.translate(
                  offset: Offset(0, bounceValue),
                  child: Transform.scale(
                    scale: 0.95 + (_controller.value * 0.05),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: FlutterFlowTheme.of(context)
                                .primary
                                .withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/female-doctor.png',
                          width: 40.0,
                          height: 40.0,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // Fallback to a placeholder if image fails to load
                            return Container(
                              width: 40.0,
                              height: 40.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: FlutterFlowTheme.of(context).primary,
                              ),
                              child: Icon(
                                Icons.person,
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                size: 24.0,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlowRing({required double delay}) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final animatedValue = (_controller.value + delay) % 1.0;
        return Transform.scale(
          scale: 1.0 + (animatedValue * 0.5),
          child: Opacity(
            opacity: 0.4 * (1 - animatedValue),
            child: Container(
              width: 50.0 + (animatedValue * 20),
              height: 50.0 + (animatedValue * 20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: FlutterFlowTheme.of(context)
                      .primary
                      .withOpacity(0.5 - (animatedValue * 0.3)),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: FlutterFlowTheme.of(context)
                        .primary
                        .withOpacity(0.2 * (1 - animatedValue)),
                    blurRadius: 8 + (animatedValue * 5),
                    spreadRadius: 1 + (animatedValue * 2),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// AI Chat Modal Widget
class AIChatModal extends StatefulWidget {
  final String userPhoneNumber;
  final String userName;

  const AIChatModal({
    super.key,
    required this.userPhoneNumber,
    required this.userName,
  });

  @override
  State<AIChatModal> createState() => _AIChatModalState();
}

class _AIChatModalState extends State<AIChatModal> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  bool _isConnected = false;
  bool _isInitializing = true;
  final _scrollController = ScrollController();
  
  // IMPORTANT: Update this URL to your actual backend URL
  // If you're using Vercel, it should be: https://your-project-name.vercel.app/api
  // For local testing: http://localhost:8000 (if running locally)
  static const String _backendUrl = 'https://rudo-mobile-app.vercel.app/api';
  
  // Firestore references
  late CollectionReference _chatsCollection;
  late DocumentReference _userChatDoc;
  late CollectionReference _messagesCollection;

  @override
  void initState() {
    super.initState();
    print('AIChatModal initializing...');
    print('Phone: ${widget.userPhoneNumber}, Name: ${widget.userName}');
    _initializeFirestore();
    _initializeChat();
  }

  void _initializeFirestore() {
    print('Initializing Firestore...');
    try {
      // Initialize Firestore references
      final firestore = FirebaseFirestore.instance;
      _chatsCollection = firestore.collection('whatsapp_chats');
      
      // Use current user UID from authentication
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        print('Current user UID: ${currentUser.uid}');
        _userChatDoc = _chatsCollection.doc(currentUser.uid);
        _messagesCollection = _userChatDoc.collection('messages');
        
        // Create the chat document if it doesn't exist
        _userChatDoc.set({
          'user_id': currentUser.uid,
          'phone_number': widget.userPhoneNumber,
          'user_name': widget.userName,
          'created_at': FieldValue.serverTimestamp(),
          'updated_at': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        
        print('Firestore initialized successfully');
      } else {
        print('Warning: No current user found for Firestore');
      }
    } catch (e) {
      print('Error initializing Firestore: $e');
    }
  }

  Future<void> _initializeChat() async {
    print('Initializing chat with backend...');
    
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        print('Error: User not authenticated');
        throw Exception('User not authenticated');
      }

      print('Checking backend health...');
      
      // First, check if the backend is healthy
      final healthResponse = await http.get(
        Uri.parse('$_backendUrl/health'),
        headers: {'Content-Type': 'application/json'},
      );

      print('Health check status: ${healthResponse.statusCode}');
      
      if (healthResponse.statusCode != 200) {
        throw Exception('Backend is not healthy. Status: ${healthResponse.statusCode}');
      }

      // Load existing messages
      await _loadChatHistory();
      
      // Set up real-time listener
      _setupMessageListener();
      
      setState(() {
        _isConnected = true;
        _isInitializing = false;
      });
      
      _scrollToBottom();
      print('Chat initialized successfully!');
      
    } catch (e) {
      print('Error initializing chat: $e');
      setState(() {
        _isInitializing = false;
      });
      
      // Fallback: Show error message
      _messages.add(ChatMessage(
        text: 'Unable to connect to AI assistant. Please check your internet connection and try again.',
        isUser: false,
        timestamp: DateTime.now(),
      ));
    }
  }

  Future<void> _loadChatHistory() async {
    print('Loading chat history...');
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        print('No user for chat history');
        return;
      }

      print('Fetching chat history from Firestore for user: ${currentUser.uid}');
      
      // Load from Firestore
      final snapshot = await _messagesCollection
          .orderBy('timestamp', descending: false)
          .limit(50)
          .get();

      print('Loaded ${snapshot.docs.length} messages from Firestore');
      
      setState(() {
        _messages.clear();
        _messages.addAll(snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          
          DateTime timestamp;
          try {
            if (data['timestamp'] is Timestamp) {
              timestamp = (data['timestamp'] as Timestamp).toDate();
            } else {
              timestamp = DateTime.now();
            }
          } catch (e) {
            timestamp = DateTime.now();
          }
          
          return ChatMessage(
            text: data['content'] ?? '',
            isUser: data['is_user'] ?? false,
            timestamp: timestamp,
          );
        }).toList());
      });
      
    } catch (e) {
      print('Error loading chat history: $e');
      // Fallback to loading from backend API
      await _loadChatHistoryFromBackend();
    }
  }

  Future<void> _loadChatHistoryFromBackend() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) return;

      print('Fetching chat history from backend API...');
      final response = await http.get(
        Uri.parse('$_backendUrl/chat-history/${currentUser.uid}'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final messages = data['messages'] as List<dynamic>;
        print('Loaded ${messages.length} messages from backend');
        
        setState(() {
          _messages.clear();
          _messages.addAll(messages.map((msg) {
            DateTime timestamp;
            try {
              if (msg['timestamp'] is String) {
                timestamp = DateTime.parse(msg['timestamp']);
              } else if (msg['timestamp'] != null && msg['timestamp']['_seconds'] != null) {
                timestamp = DateTime.fromMillisecondsSinceEpoch(
                  msg['timestamp']['_seconds'] * 1000,
                );
              } else {
                timestamp = DateTime.now();
              }
            } catch (e) {
              timestamp = DateTime.now();
            }
            
            return ChatMessage(
              text: msg['content'] ?? '',
              isUser: msg['is_user'] ?? false,
              timestamp: timestamp,
            );
          }).toList());
        });
      }
    } catch (e) {
      print('Error loading from backend: $e');
    }
  }

  void _setupMessageListener() {
    print('Setting up Firestore message listener...');
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      print('No user for message listener');
      return;
    }

    // Listen for new messages in Firestore
    _messagesCollection
        .orderBy('timestamp', descending: false)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.docChanges.isNotEmpty) {
        for (final change in snapshot.docChanges) {
          if (change.type == DocumentChangeType.added) {
            final messageData = change.doc.data() as Map<String, dynamic>;
            final content = messageData['content'] ?? '';
            final isUser = messageData['is_user'] ?? false;
            final messageId = change.doc.id;
            
            // Check if message already exists
            final exists = _messages.any((msg) => msg.text == content);
            
            if (!exists) {
              DateTime timestamp;
              try {
                if (messageData['timestamp'] is Timestamp) {
                  timestamp = (messageData['timestamp'] as Timestamp).toDate();
                } else {
                  timestamp = DateTime.now();
                }
              } catch (e) {
                timestamp = DateTime.now();
              }
              
              setState(() {
                _messages.add(ChatMessage(
                  text: content,
                  isUser: isUser,
                  timestamp: timestamp,
                ));
                _isLoading = false;
              });
              
              _scrollToBottom();
              print('New message added to UI: ${content.length > 30 ? '${content.substring(0, 30)}...' : content}');
            }
          }
        }
      }
    });
  }

  @override
  void dispose() {
    print('AIChatModal disposing...');
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage(String message) async {
    if (message.trim().isEmpty || !_isConnected) {
      print('Cannot send message: connected=$_isConnected, message="$message"');
      return;
    }
    
    final trimmedMessage = message.trim();
    final currentUser = FirebaseAuth.instance.currentUser;
    
    if (currentUser == null) {
      print('No current user, cannot send message');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please sign in to send messages'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    print('Sending message: "$trimmedMessage"');
    
    // Add user message to UI immediately
    setState(() {
      _messages.add(ChatMessage(
        text: trimmedMessage,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _isLoading = true;
    });
    
    _messageController.clear();
    _scrollToBottom();

    try {
      // First, save user message to Firestore
      await _messagesCollection.add({
        'content': trimmedMessage,
        'is_user': true,
        'timestamp': FieldValue.serverTimestamp(),
        'created_at': DateTime.now().toIso8601String(),
      });
      
      print('User message saved to Firestore');

      // Send message to backend
      print('Calling backend chat endpoint...');
      final response = await http.post(
        Uri.parse('$_backendUrl/chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'user_id': currentUser.uid,
          'message': trimmedMessage,
          'phone_number': widget.userPhoneNumber,
          'session_id': currentUser.uid,
        }),
      );

      print('Backend response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final aiResponse = data['reply'] ?? 'I received your message.';
        
        print('AI Response received: ${aiResponse.length > 50 ? '${aiResponse.substring(0, 50)}...' : aiResponse}');
        
        // Save AI response to Firestore
        await _messagesCollection.add({
          'content': aiResponse,
          'is_user': false,
          'timestamp': FieldValue.serverTimestamp(),
          'created_at': DateTime.now().toIso8601String(),
        });
        
        print('AI response saved to Firestore');
        
        // Update the chat document
        await _userChatDoc.update({
          'updated_at': FieldValue.serverTimestamp(),
          'last_message': trimmedMessage,
        });
        
      } else {
        throw Exception('Backend returned status: ${response.statusCode}');
      }
      
    } catch (e) {
      print('Error sending message: $e');
      setState(() {
        _isLoading = false;
        _messages.add(ChatMessage(
          text: 'Failed to send message. Please try again.',
          isUser: false,
          timestamp: DateTime.now(),
        ));
      });
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    print('Building AIChatModal UI, connected: $_isConnected, initializing: $_isInitializing');
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                // Connection status
                Container(
                  width: 10,
                  height: 10,
                  margin: EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isInitializing
                        ? Colors.orange
                        : _isConnected
                            ? Colors.green
                            : Colors.red,
                  ),
                ),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Icon(
                    Icons.medical_services,
                    color: FlutterFlowTheme.of(context).primary,
                    size: 24,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rudo AI Assistant',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.0,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      Text(
                        _isInitializing
                            ? 'Initializing...'
                            : _isConnected
                                ? 'Connected • 24/7 Support'
                                : 'Disconnected',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12.0,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // Chat messages
          Expanded(
            child: _isInitializing
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Connecting to AI Assistant...',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  )
                : _messages.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chat_bubble_outline,
                              size: 64,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Start chatting with Rudo',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Your AI Pregnancy Assistant',
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).secondaryText,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        padding: EdgeInsets.all(16),
                        itemCount: _messages.length + (_isLoading ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index < _messages.length) {
                            final message = _messages[index];
                            return _ChatBubble(message: message);
                          } else {
                            return _TypingIndicator();
                          }
                        },
                      ),
          ),

          // Message input
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).primaryBackground,
              border: Border(
                top: BorderSide(
                  color: FlutterFlowTheme.of(context).alternate,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).alternate,
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 16),
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            enabled: _isConnected && !_isInitializing,
                            decoration: InputDecoration(
                              hintText: _isInitializing
                                  ? 'Initializing...'
                                  : 'Type your message...',
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                fontFamily: 'Poppins',
                              ),
                            ),
                            maxLines: null,
                            onSubmitted: (value) {
                              if (value.trim().isNotEmpty && _isConnected) {
                                _sendMessage(value.trim());
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isConnected && !_isInitializing
                        ? FlutterFlowTheme.of(context).primary
                        : FlutterFlowTheme.of(context).secondaryText,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      if (!_isConnected || _isInitializing) {
                        print('Cannot send: connected=$_isConnected, initializing=$_isInitializing');
                        return;
                      }
                      
                      final message = _messageController.text.trim();
                      if (message.isNotEmpty) {
                        _sendMessage(message);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Info footer
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).primaryBackground,
              border: Border(
                top: BorderSide(
                  color: FlutterFlowTheme.of(context).alternate,
                  width: 0.5,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.info_outline,
                  size: 12,
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
                SizedBox(width: 4),
                Flexible(
                  child: Text(
                    'Messages sent via WhatsApp • AI-powered responses',
                    style: TextStyle(
                      fontSize: 10,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      fontFamily: 'Poppins',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Chat message bubble
class _ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser)
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: FlutterFlowTheme.of(context).primary,
              ),
              child: Icon(
                Icons.medical_services,
                size: 16,
                color: Colors.white,
              ),
            ),
          SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment:
                  isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isUser
                        ? FlutterFlowTheme.of(context).primary
                        : FlutterFlowTheme.of(context).primaryBackground,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      color: isUser
                          ? Colors.white
                          : FlutterFlowTheme.of(context).primaryText,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  _formatTime(message.timestamp),
                  style: TextStyle(
                    fontSize: 10,
                    color: FlutterFlowTheme.of(context).secondaryText,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
          if (isUser) SizedBox(width: 8),
          if (isUser)
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: FlutterFlowTheme.of(context).accent1,
              ),
              child: Icon(
                Icons.person,
                size: 16,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}

// Typing indicator
class _TypingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: FlutterFlowTheme.of(context).primary,
            ),
            child: Icon(
              Icons.medical_services,
              size: 16,
              color: Colors.white,
            ),
          ),
          SizedBox(width: 8),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).primaryBackground,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: FlutterFlowTheme.of(context).secondaryText,
                  ),
                ).animate(onPlay: (controller) => controller.repeat()).effect(
                  duration: 400.ms,
                  curve: Curves.easeInOut,
                ).slideY(
                  begin: 0,
                  end: -0.1,
                ),
                Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: FlutterFlowTheme.of(context).secondaryText,
                  ),
                ).animate(onPlay: (controller) => controller.repeat()).effect(
                  duration: 400.ms,
                  curve: Curves.easeInOut,
                  delay: 100.ms,
                ).slideY(
                  begin: 0,
                  end: -0.1,
                ),
                Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: FlutterFlowTheme.of(context).secondaryText,
                  ),
                ).animate(onPlay: (controller) => controller.repeat()).effect(
                  duration: 400.ms,
                  curve: Curves.easeInOut,
                  delay: 200.ms,
                ).slideY(
                  begin: 0,
                  end: -0.1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Chat message model
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}