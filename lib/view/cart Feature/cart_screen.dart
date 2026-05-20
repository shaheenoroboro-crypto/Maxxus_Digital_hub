// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// // --- MOCK DATA MODEL ---
// class VisitProfile {
//   final String name;
//   final String location;
//   final String imageUrl;

//   VisitProfile({
//     required this.name,
//     required this.location,
//     required this.imageUrl,
//   });
// }

// class VisitScreen extends StatelessWidget {
//   final String heading;
//   VisitScreen({super.key,required this.heading});

//   // Dummy Data matching your UI image
//   final List<VisitProfile> _visitedProfiles = [
//     VisitProfile(
//       name: 'Maria D. Neal',
//       location: 'Chicago',
//       imageUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&q=80&w=400',
//     ),
//     VisitProfile(
//       name: 'Bertha K. Owens',
//       location: 'Chicago',
//       imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=400',
//     ),
//     VisitProfile(
//       name: 'Dot R. Keefe',
//       location: 'Chicago',
//       imageUrl: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&q=80&w=400',
//     ),
//     VisitProfile(
//       name: 'Christine J',
//       location: 'Chicago',
//       imageUrl: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&q=80&w=400',
//     ),
//     VisitProfile(
//       name: 'Teri J. Paine', // Assuming names from previous layout for bottom rows
//       location: 'Chicago',
//       imageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=400',
//     ),
//     VisitProfile(
//       name: 'Kim K. Wilson',
//       location: 'Chicago',
//       imageUrl: 'https://images.unsplash.com/photo-1524250502761-1ac6f2e30d43?auto=format&fit=crop&q=80&w=400',
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,

//       // 🔝 Top AppBar (Standard across your app)
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.menu, color: Colors.black, size: 28.sp),
//           onPressed: () {},
//         ),
//         title: Text(
//           'Pagebells',
//           style: TextStyle(
//             color: theme.primaryColor,
//             fontSize: 24.sp,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           Stack(
//             alignment: Alignment.center,
//             children: [
//               IconButton(
//                 icon: Icon(Icons.notifications_none, color: Colors.black, size: 26.sp),
//                 onPressed: () {},
//               ),
//               Positioned(
//                 top: 12.h,
//                 right: 12.w,
//                 child: Container(
//                   width: 8.w,
//                   height: 8.w,
//                   decoration: const BoxDecoration(
//                     color: Color(0xFFE53935),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           IconButton(
//             icon: Icon(Icons.tune, color: Colors.black, size: 26.sp),
//             onPressed: () {},
//           ),
//           SizedBox(width: 8.w),
//         ],
//       ),

//       body: Column(
//         children: [
//           // 🔙 Header Row: Back Button & Title
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   decoration: const BoxDecoration(
//                     color: AppTheme.backButtonBg, // Light purple bg
//                     shape: BoxShape.circle,
//                   ),
//                   child: IconButton(
//                     icon: Icon(Icons.arrow_back, color: Colors.black, size: 24.sp),
//                     onPressed: () {
//                       Navigator.pop(context); // Navigate back
//                     },
//                   ),
//                 ),
//                 Text(
//                   heading,
//                   style: TextStyle(
//                     fontSize: 22.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black,
//                     fontFamily: 'Poppins',
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // 🎴 Profile Grid
//           Expanded(
//             child: GridView.builder(
//               padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2, // 2 columns
//                 crossAxisSpacing: 16.w, // Horizontal space between cards
//                 mainAxisSpacing: 16.h, // Vertical space between cards
//                 childAspectRatio: 0.78, // Adjusted to look like the design without buttons
//               ),
//               itemCount: _visitedProfiles.length,
//               itemBuilder: (context, index) {
//                 return _buildProfileCard(context, _visitedProfiles[index]);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // 🛠 Helper: Build Individual Profile Card
//   Widget _buildProfileCard(BuildContext context, VisitProfile profile) {
//     return GestureDetector(
//       onTap: () {
//         // You can link this to the LikedProfileDetailScreen or a similar detail screen
//         print('Tapped on ${profile.name}');
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16.r),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(16.r),
//           child: Stack(
//             children: [
//               // 🖼️ Background Image
//               Positioned.fill(
//                 child: Image.network(
//                   profile.imageUrl,
//                   fit: BoxFit.cover,
//                 ),
//               ),

//               // 🌑 Dark Semi-Transparent Overlay (Bottom half)
//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 right: 0,
//                 child: Container(
//                   // Use a bluish-grey semi-transparent overlay like the design
//                   color: const Color(0xFF4A5E6B).withOpacity(0.85),
//                   padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // 📛 Name
//                       Text(
//                         profile.name,
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w600,
//                           fontFamily: 'Poppins',
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         textAlign: TextAlign.center,
//                       ),
//                       SizedBox(height: 4.h),
//                       // 📍 Location
//                       Text(
//                         profile.location,
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 12.sp,
//                           fontFamily: 'Poppins',
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }