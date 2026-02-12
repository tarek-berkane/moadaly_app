import 'package:flutter/material.dart';

const _LOADING_WIDGET = CircularProgressIndicator(strokeWidth: 1.5);

const LOADING_LG_WIDGET = SizedBox(height: 40, width: 40, child: _LOADING_WIDGET);
const LOADING_MD_WIDGET = SizedBox(height: 30, width: 30, child: _LOADING_WIDGET);
const LOADING_SM_WIDGET = SizedBox(height: 20, width: 20, child: _LOADING_WIDGET);
