/*
 * Copyright 2023 The Android Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

class MaterialAnalytics {
  final String material;
  final double avgDelayDays;
  final double rejectionPct;
  final double rate;
  final int delayQty;
  final int totalQty;
  final int delVariance;

  MaterialAnalytics({
    required this.material,
    required this.avgDelayDays,
    required this.rejectionPct,
    required this.rate,
    required this.delayQty,
    required this.totalQty,
    required this.delVariance,
  });

  factory MaterialAnalytics.fromJson(Map<String, dynamic> json) {
    return MaterialAnalytics(
      material: json['material'] ?? "",
      avgDelayDays: (json['avgDelayDays'] ?? 0).toDouble(),
      rejectionPct: (json['rejectionsPct'] ?? 0).toDouble(),
      rate: (json['rate'] ?? 0).toDouble(),
      delayQty: json['delayQty'] ?? 0,
      totalQty: json['totalPOQty'] ?? 0,
      delVariance: json['delVariance'] ?? 0,
    );
  }
}