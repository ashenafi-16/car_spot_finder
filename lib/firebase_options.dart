// File generated based on google-services.json
// This file provides Firebase configuration for all platforms

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // Android configuration from google-services.json
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyALoV2-H7m4yQKxhqSVZMBA_6cIfyWQXdM',
    appId: '1:133957540618:android:9c35596ba010b1fd64f8f3',
    messagingSenderId: '133957540618',
    projectId: 'car-spot-finder',
    storageBucket: 'car-spot-finder.firebasestorage.app',
  );

  // Web configuration - uses same project
  // NOTE: You may need to get Web-specific credentials from Firebase Console
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyALoV2-H7m4yQKxhqSVZMBA_6cIfyWQXdM',
    appId: '1:133957540618:web:YOUR_WEB_APP_ID', // Update this from Firebase Console
    messagingSenderId: '133957540618',
    projectId: 'car-spot-finder',
    storageBucket: 'car-spot-finder.firebasestorage.app',
    authDomain: 'car-spot-finder.firebaseapp.com',
  );

  // iOS configuration - placeholder (update from GoogleService-Info.plist)
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyALoV2-H7m4yQKxhqSVZMBA_6cIfyWQXdM',
    appId: '1:133957540618:ios:YOUR_IOS_APP_ID', // Update from Firebase Console
    messagingSenderId: '133957540618',
    projectId: 'car-spot-finder',
    storageBucket: 'car-spot-finder.firebasestorage.app',
    iosBundleId: 'parking-app',
  );

  // macOS configuration - placeholder
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyALoV2-H7m4yQKxhqSVZMBA_6cIfyWQXdM',
    appId: '1:133957540618:ios:YOUR_IOS_APP_ID',
    messagingSenderId: '133957540618',
    projectId: 'car-spot-finder',
    storageBucket: 'car-spot-finder.firebasestorage.app',
    iosBundleId: 'parking-app',
  );

  // Windows configuration - placeholder
  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyALoV2-H7m4yQKxhqSVZMBA_6cIfyWQXdM',
    appId: '1:133957540618:web:YOUR_WEB_APP_ID',
    messagingSenderId: '133957540618',
    projectId: 'car-spot-finder',
    storageBucket: 'car-spot-finder.firebasestorage.app',
    authDomain: 'car-spot-finder.firebaseapp.com',
  );
}
