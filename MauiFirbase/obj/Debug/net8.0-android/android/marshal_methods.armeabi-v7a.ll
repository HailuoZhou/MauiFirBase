; ModuleID = 'marshal_methods.armeabi-v7a.ll'
source_filename = "marshal_methods.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [391 x ptr] zeroinitializer, align 4

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [776 x i32] [
	i32 2616222, ; 0: System.Net.NetworkInformation.dll => 0x27eb9e => 68
	i32 6657927, ; 1: Xamarin.Grpc.Protobuf.Lite.dll => 0x659787 => 336
	i32 9414545, ; 2: Xamarin.Grpc.Android => 0x8fa791 => 331
	i32 10166715, ; 3: System.Net.NameResolution.dll => 0x9b21bb => 67
	i32 15721112, ; 4: System.Runtime.Intrinsics.dll => 0xefe298 => 108
	i32 32687329, ; 5: Xamarin.AndroidX.Lifecycle.Runtime => 0x1f2c4e1 => 245
	i32 34715100, ; 6: Xamarin.Google.Guava.ListenableFuture.dll => 0x211b5dc => 316
	i32 34839235, ; 7: System.IO.FileSystem.DriveInfo => 0x2139ac3 => 48
	i32 35999526, ; 8: Xamarin.Firebase.Functions.dll => 0x2254f26 => 294
	i32 39485524, ; 9: System.Net.WebSockets.dll => 0x25a8054 => 80
	i32 42639949, ; 10: System.Threading.Thread => 0x28aa24d => 145
	i32 57305218, ; 11: Xamarin.KotlinX.Coroutines.Play.Services => 0x36a6882 => 348
	i32 66541672, ; 12: System.Diagnostics.StackTrace => 0x3f75868 => 30
	i32 67008169, ; 13: zh-Hant\Microsoft.Maui.Controls.resources => 0x3fe76a9 => 383
	i32 68219467, ; 14: System.Security.Cryptography.Primitives => 0x410f24b => 124
	i32 72070932, ; 15: Microsoft.Maui.Graphics.dll => 0x44bb714 => 188
	i32 82292897, ; 16: System.Runtime.CompilerServices.VisualC.dll => 0x4e7b0a1 => 102
	i32 87783800, ; 17: Xamarin.GooglePlayServices.Ads.Identifier => 0x53b7978 => 318
	i32 99966887, ; 18: Xamarin.Firebase.Iid.dll => 0x5f55fa7 => 295
	i32 101534019, ; 19: Xamarin.AndroidX.SlidingPaneLayout => 0x60d4943 => 263
	i32 103834273, ; 20: Xamarin.Firebase.Annotations.dll => 0x63062a1 => 278
	i32 117431740, ; 21: System.Runtime.InteropServices => 0x6ffddbc => 107
	i32 120558881, ; 22: Xamarin.AndroidX.SlidingPaneLayout.dll => 0x72f9521 => 263
	i32 122350210, ; 23: System.Threading.Channels.dll => 0x74aea82 => 139
	i32 123938660, ; 24: Xamarin.Firebase.Abt.dll => 0x7632764 => 276
	i32 134690465, ; 25: Xamarin.Kotlin.StdLib.Jdk7.dll => 0x80736a1 => 343
	i32 142721839, ; 26: System.Net.WebHeaderCollection => 0x881c32f => 77
	i32 147669188, ; 27: Plugin.Firebase.Core.dll => 0x8cd40c4 => 193
	i32 149972175, ; 28: System.Security.Cryptography.Primitives.dll => 0x8f064cf => 124
	i32 159306688, ; 29: System.ComponentModel.Annotations => 0x97ed3c0 => 13
	i32 165246403, ; 30: Xamarin.AndroidX.Collection.dll => 0x9d975c3 => 218
	i32 176265551, ; 31: System.ServiceProcess => 0xa81994f => 132
	i32 182336117, ; 32: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0xade3a75 => 265
	i32 184328833, ; 33: System.ValueTuple.dll => 0xafca281 => 151
	i32 195452805, ; 34: vi/Microsoft.Maui.Controls.resources.dll => 0xba65f85 => 380
	i32 199333315, ; 35: zh-HK/Microsoft.Maui.Controls.resources.dll => 0xbe195c3 => 381
	i32 205061960, ; 36: System.ComponentModel => 0xc38ff48 => 18
	i32 209399409, ; 37: Xamarin.AndroidX.Browser.dll => 0xc7b2e71 => 216
	i32 220171995, ; 38: System.Diagnostics.Debug => 0xd1f8edb => 26
	i32 227054016, ; 39: Xamarin.GoogleAndroid.Annotations.dll => 0xd8891c0 => 317
	i32 230216969, ; 40: Xamarin.AndroidX.Legacy.Support.Core.Utils.dll => 0xdb8d509 => 239
	i32 230752869, ; 41: Microsoft.CSharp.dll => 0xdc10265 => 1
	i32 231409092, ; 42: System.Linq.Parallel => 0xdcb05c4 => 59
	i32 231814094, ; 43: System.Globalization => 0xdd133ce => 42
	i32 246610117, ; 44: System.Reflection.Emit.Lightweight => 0xeb2f8c5 => 91
	i32 261689757, ; 45: Xamarin.AndroidX.ConstraintLayout.dll => 0xf99119d => 222
	i32 266337479, ; 46: Xamarin.Google.Guava.FailureAccess.dll => 0xfdffcc7 => 315
	i32 271099684, ; 47: Xamarin.Grpc.OkHttp => 0x1028a724 => 335
	i32 276479776, ; 48: System.Threading.Timer.dll => 0x107abf20 => 147
	i32 278686392, ; 49: Xamarin.AndroidX.Lifecycle.LiveData.dll => 0x109c6ab8 => 241
	i32 280482487, ; 50: Xamarin.AndroidX.Interpolator => 0x10b7d2b7 => 238
	i32 280992041, ; 51: cs/Microsoft.Maui.Controls.resources.dll => 0x10bf9929 => 352
	i32 291076382, ; 52: System.IO.Pipes.AccessControl.dll => 0x1159791e => 54
	i32 293936332, ; 53: Xamarin.GooglePlayServices.Auth.Api.Phone.dll => 0x11851ccc => 319
	i32 298918909, ; 54: System.Net.Ping.dll => 0x11d123fd => 69
	i32 317674968, ; 55: vi\Microsoft.Maui.Controls.resources => 0x12ef55d8 => 380
	i32 318968648, ; 56: Xamarin.AndroidX.Activity.dll => 0x13031348 => 207
	i32 321597661, ; 57: System.Numerics => 0x132b30dd => 83
	i32 327734428, ; 58: Plugin.Firebase.Storage.dll => 0x1388d49c => 199
	i32 336156722, ; 59: ja/Microsoft.Maui.Controls.resources.dll => 0x14095832 => 365
	i32 342366114, ; 60: Xamarin.AndroidX.Lifecycle.Common => 0x146817a2 => 240
	i32 356389973, ; 61: it/Microsoft.Maui.Controls.resources.dll => 0x153e1455 => 364
	i32 360082299, ; 62: System.ServiceModel.Web => 0x15766b7b => 131
	i32 367780167, ; 63: System.IO.Pipes => 0x15ebe147 => 55
	i32 374914964, ; 64: System.Transactions.Local => 0x1658bf94 => 149
	i32 374925665, ; 65: Xamarin.Firebase.Analytics => 0x1658e961 => 277
	i32 375677976, ; 66: System.Net.ServicePoint.dll => 0x16646418 => 74
	i32 379916513, ; 67: System.Threading.Thread.dll => 0x16a510e1 => 145
	i32 385762202, ; 68: System.Memory.dll => 0x16fe439a => 62
	i32 392610295, ; 69: System.Threading.ThreadPool.dll => 0x1766c1f7 => 146
	i32 395744057, ; 70: _Microsoft.Android.Resource.Designer => 0x17969339 => 387
	i32 403441872, ; 71: WindowsBase => 0x180c08d0 => 165
	i32 419109368, ; 72: Plugin.Firebase.Firestore.dll => 0x18fb19f8 => 196
	i32 435591531, ; 73: sv/Microsoft.Maui.Controls.resources.dll => 0x19f6996b => 376
	i32 441335492, ; 74: Xamarin.AndroidX.ConstraintLayout.Core => 0x1a4e3ec4 => 223
	i32 442565967, ; 75: System.Collections => 0x1a61054f => 12
	i32 443493152, ; 76: Xamarin.Google.Android.Recaptcha => 0x1a6f2b20 => 309
	i32 450948140, ; 77: Xamarin.AndroidX.Fragment.dll => 0x1ae0ec2c => 236
	i32 451504562, ; 78: System.Security.Cryptography.X509Certificates => 0x1ae969b2 => 125
	i32 453011810, ; 79: Xamarin.Firebase.Database.Collection.dll => 0x1b006962 => 287
	i32 456227837, ; 80: System.Web.HttpUtility.dll => 0x1b317bfd => 152
	i32 459347974, ; 81: System.Runtime.Serialization.Primitives.dll => 0x1b611806 => 113
	i32 465846621, ; 82: mscorlib => 0x1bc4415d => 166
	i32 469710990, ; 83: System.dll => 0x1bff388e => 164
	i32 476646585, ; 84: Xamarin.AndroidX.Interpolator.dll => 0x1c690cb9 => 238
	i32 485140951, ; 85: Xamarin.Google.Android.DataTransport.TransportRuntime => 0x1ceaa9d7 => 306
	i32 486930444, ; 86: Xamarin.AndroidX.LocalBroadcastManager.dll => 0x1d05f80c => 251
	i32 493301629, ; 87: Xamarin.Firebase.AppCheck.Interop.dll => 0x1d672f7d => 279
	i32 495452658, ; 88: Xamarin.Google.Android.DataTransport.TransportRuntime.dll => 0x1d8801f2 => 306
	i32 498788369, ; 89: System.ObjectModel => 0x1dbae811 => 84
	i32 500358224, ; 90: id/Microsoft.Maui.Controls.resources.dll => 0x1dd2dc50 => 363
	i32 503918385, ; 91: fi/Microsoft.Maui.Controls.resources.dll => 0x1e092f31 => 357
	i32 507148113, ; 92: Xamarin.Google.Android.DataTransport.TransportApi.dll => 0x1e3a7751 => 304
	i32 513247710, ; 93: Microsoft.Extensions.Primitives.dll => 0x1e9789de => 182
	i32 526420162, ; 94: System.Transactions.dll => 0x1f6088c2 => 150
	i32 527452488, ; 95: Xamarin.Kotlin.StdLib.Jdk7 => 0x1f704948 => 343
	i32 530272170, ; 96: System.Linq.Queryable => 0x1f9b4faa => 60
	i32 539058512, ; 97: Microsoft.Extensions.Logging => 0x20216150 => 178
	i32 540030774, ; 98: System.IO.FileSystem.dll => 0x20303736 => 51
	i32 542030372, ; 99: Xamarin.GooglePlayServices.Stats => 0x204eba24 => 329
	i32 545304856, ; 100: System.Runtime.Extensions => 0x2080b118 => 103
	i32 546455878, ; 101: System.Runtime.Serialization.Xml => 0x20924146 => 114
	i32 549171840, ; 102: System.Globalization.Calendars => 0x20bbb280 => 40
	i32 557405415, ; 103: Jsr305Binding => 0x213954e7 => 310
	i32 569601784, ; 104: Xamarin.AndroidX.Window.Extensions.Core.Core => 0x21f36ef8 => 274
	i32 577335427, ; 105: System.Security.Cryptography.Cng => 0x22697083 => 120
	i32 589597883, ; 106: Xamarin.GooglePlayServices.Auth.Api.Phone => 0x23248cbb => 319
	i32 592146354, ; 107: pt-BR/Microsoft.Maui.Controls.resources.dll => 0x234b6fb2 => 371
	i32 601371474, ; 108: System.IO.IsolatedStorage.dll => 0x23d83352 => 52
	i32 605376203, ; 109: System.IO.Compression.FileSystem => 0x24154ecb => 44
	i32 613668793, ; 110: System.Security.Cryptography.Algorithms => 0x2493d7b9 => 119
	i32 627609679, ; 111: Xamarin.AndroidX.CustomView => 0x2568904f => 228
	i32 627931235, ; 112: nl\Microsoft.Maui.Controls.resources => 0x256d7863 => 369
	i32 639843206, ; 113: Xamarin.AndroidX.Emoji2.ViewsHelper.dll => 0x26233b86 => 234
	i32 643868501, ; 114: System.Net => 0x2660a755 => 81
	i32 644719811, ; 115: Xamarin.GooglePlayServices.Measurement.Impl => 0x266da4c3 => 326
	i32 662205335, ; 116: System.Text.Encodings.Web.dll => 0x27787397 => 136
	i32 663517072, ; 117: Xamarin.AndroidX.VersionedParcelable => 0x278c7790 => 270
	i32 666292255, ; 118: Xamarin.AndroidX.Arch.Core.Common.dll => 0x27b6d01f => 214
	i32 672442732, ; 119: System.Collections.Concurrent => 0x2814a96c => 8
	i32 683518922, ; 120: System.Net.Security => 0x28bdabca => 73
	i32 688181140, ; 121: ca/Microsoft.Maui.Controls.resources.dll => 0x2904cf94 => 351
	i32 690569205, ; 122: System.Xml.Linq.dll => 0x29293ff5 => 155
	i32 691348768, ; 123: Xamarin.KotlinX.Coroutines.Android.dll => 0x29352520 => 345
	i32 693804605, ; 124: System.Windows => 0x295a9e3d => 154
	i32 699345723, ; 125: System.Reflection.Emit => 0x29af2b3b => 92
	i32 700284507, ; 126: Xamarin.Jetbrains.Annotations => 0x29bd7e5b => 341
	i32 700358131, ; 127: System.IO.Compression.ZipFile => 0x29be9df3 => 45
	i32 706645707, ; 128: ko/Microsoft.Maui.Controls.resources.dll => 0x2a1e8ecb => 366
	i32 709557578, ; 129: de/Microsoft.Maui.Controls.resources.dll => 0x2a4afd4a => 354
	i32 712915335, ; 130: Xamarin.Grpc.Api => 0x2a7e3987 => 332
	i32 714456728, ; 131: Square.OkIO.JVM.dll => 0x2a95be98 => 202
	i32 720511267, ; 132: Xamarin.Kotlin.StdLib.Jdk8 => 0x2af22123 => 344
	i32 722857257, ; 133: System.Runtime.Loader.dll => 0x2b15ed29 => 109
	i32 735137430, ; 134: System.Security.SecureString.dll => 0x2bd14e96 => 129
	i32 752232764, ; 135: System.Diagnostics.Contracts.dll => 0x2cd6293c => 25
	i32 755313932, ; 136: Xamarin.Android.Glide.Annotations.dll => 0x2d052d0c => 204
	i32 759454413, ; 137: System.Net.Requests => 0x2d445acd => 72
	i32 762598435, ; 138: System.IO.Pipes.dll => 0x2d745423 => 55
	i32 763781610, ; 139: Xamarin.Google.Android.Play.Integrity => 0x2d8661ea => 308
	i32 775507847, ; 140: System.IO.Compression => 0x2e394f87 => 46
	i32 777317022, ; 141: sk\Microsoft.Maui.Controls.resources => 0x2e54ea9e => 375
	i32 789151979, ; 142: Microsoft.Extensions.Options => 0x2f0980eb => 181
	i32 790371945, ; 143: Xamarin.AndroidX.CustomView.PoolingContainer.dll => 0x2f1c1e69 => 229
	i32 804715423, ; 144: System.Data.Common => 0x2ff6fb9f => 22
	i32 807930345, ; 145: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx.dll => 0x302809e9 => 243
	i32 823281589, ; 146: System.Private.Uri.dll => 0x311247b5 => 86
	i32 830298997, ; 147: System.IO.Compression.Brotli => 0x317d5b75 => 43
	i32 832635846, ; 148: System.Xml.XPath.dll => 0x31a103c6 => 160
	i32 834051424, ; 149: System.Net.Quic => 0x31b69d60 => 71
	i32 843511501, ; 150: Xamarin.AndroidX.Print => 0x3246f6cd => 256
	i32 846667644, ; 151: Xamarin.Firebase.Installations.dll => 0x32771f7c => 297
	i32 856800933, ; 152: Plugin.Firebase.CloudMessaging.dll => 0x3311bea5 => 192
	i32 873119928, ; 153: Microsoft.VisualBasic => 0x340ac0b8 => 3
	i32 877678880, ; 154: System.Globalization.dll => 0x34505120 => 42
	i32 878954865, ; 155: System.Net.Http.Json => 0x3463c971 => 63
	i32 882434999, ; 156: Xamarin.Firebase.Installations.InterOp.dll => 0x3498e3b7 => 298
	i32 904024072, ; 157: System.ComponentModel.Primitives.dll => 0x35e25008 => 16
	i32 911108515, ; 158: System.IO.MemoryMappedFiles.dll => 0x364e69a3 => 53
	i32 926902833, ; 159: tr/Microsoft.Maui.Controls.resources.dll => 0x373f6a31 => 378
	i32 928116545, ; 160: Xamarin.Google.Guava.ListenableFuture => 0x3751ef41 => 316
	i32 952186615, ; 161: System.Runtime.InteropServices.JavaScript.dll => 0x38c136f7 => 105
	i32 956575887, ; 162: Xamarin.Kotlin.StdLib.Jdk8.dll => 0x3904308f => 344
	i32 961995525, ; 163: Square.OkIO.dll => 0x3956e305 => 201
	i32 965247473, ; 164: Plugin.Firebase.Core => 0x398881f1 => 193
	i32 966729478, ; 165: Xamarin.Google.Crypto.Tink.Android => 0x399f1f06 => 311
	i32 967690846, ; 166: Xamarin.AndroidX.Lifecycle.Common.dll => 0x39adca5e => 240
	i32 975236339, ; 167: System.Diagnostics.Tracing => 0x3a20ecf3 => 34
	i32 975874589, ; 168: System.Xml.XDocument => 0x3a2aaa1d => 158
	i32 986514023, ; 169: System.Private.DataContractSerialization.dll => 0x3acd0267 => 85
	i32 987214855, ; 170: System.Diagnostics.Tools => 0x3ad7b407 => 32
	i32 992768348, ; 171: System.Collections.dll => 0x3b2c715c => 12
	i32 994442037, ; 172: System.IO.FileSystem => 0x3b45fb35 => 51
	i32 996733531, ; 173: Xamarin.Google.Android.DataTransport.TransportBackendCct => 0x3b68f25b => 305
	i32 1001378077, ; 174: Plugin.Firebase.Firestore => 0x3bafd11d => 196
	i32 1001831731, ; 175: System.IO.UnmanagedMemoryStream.dll => 0x3bb6bd33 => 56
	i32 1012816738, ; 176: Xamarin.AndroidX.SavedState.dll => 0x3c5e5b62 => 260
	i32 1019214401, ; 177: System.Drawing => 0x3cbffa41 => 36
	i32 1028951442, ; 178: Microsoft.Extensions.DependencyInjection.Abstractions => 0x3d548d92 => 177
	i32 1029334545, ; 179: da/Microsoft.Maui.Controls.resources.dll => 0x3d5a6611 => 353
	i32 1031528504, ; 180: Xamarin.Google.ErrorProne.Annotations.dll => 0x3d7be038 => 313
	i32 1035644815, ; 181: Xamarin.AndroidX.AppCompat => 0x3dbaaf8f => 212
	i32 1036359102, ; 182: Xamarin.GooglePlayServices.CloudMessaging.dll => 0x3dc595be => 322
	i32 1036536393, ; 183: System.Drawing.Primitives.dll => 0x3dc84a49 => 35
	i32 1036772482, ; 184: Plugin.Firebase.Functions => 0x3dcbe482 => 197
	i32 1044663988, ; 185: System.Linq.Expressions.dll => 0x3e444eb4 => 58
	i32 1052210849, ; 186: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x3eb776a1 => 247
	i32 1067306892, ; 187: GoogleGson => 0x3f9dcf8c => 173
	i32 1082857460, ; 188: System.ComponentModel.TypeConverter => 0x408b17f4 => 17
	i32 1083590758, ; 189: Xamarin.Grpc.Util => 0x40964866 => 338
	i32 1084122840, ; 190: Xamarin.Kotlin.StdLib => 0x409e66d8 => 342
	i32 1084349130, ; 191: MauiFirbase.dll => 0x40a1daca => 0
	i32 1098259244, ; 192: System => 0x41761b2c => 164
	i32 1110581358, ; 193: Xamarin.Firebase.Auth => 0x4232206e => 280
	i32 1111591002, ; 194: Xamarin.CodeHaus.Mojo.AnimalSnifferAnnotations => 0x4241885a => 275
	i32 1118262833, ; 195: ko\Microsoft.Maui.Controls.resources => 0x42a75631 => 366
	i32 1121599056, ; 196: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.dll => 0x42da3e50 => 246
	i32 1127624469, ; 197: Microsoft.Extensions.Logging.Debug => 0x43362f15 => 180
	i32 1141947663, ; 198: Xamarin.Firebase.Measurement.Connector.dll => 0x4410bd0f => 299
	i32 1149092582, ; 199: Xamarin.AndroidX.Window => 0x447dc2e6 => 273
	i32 1159499262, ; 200: Xamarin.Grpc.Stub.dll => 0x451c8dfe => 337
	i32 1168523401, ; 201: pt\Microsoft.Maui.Controls.resources => 0x45a64089 => 372
	i32 1170634674, ; 202: System.Web.dll => 0x45c677b2 => 153
	i32 1175144683, ; 203: Xamarin.AndroidX.VectorDrawable.Animated => 0x460b48eb => 269
	i32 1178241025, ; 204: Xamarin.AndroidX.Navigation.Runtime.dll => 0x463a8801 => 254
	i32 1203215381, ; 205: pl/Microsoft.Maui.Controls.resources.dll => 0x47b79c15 => 370
	i32 1204270330, ; 206: Xamarin.AndroidX.Arch.Core.Common => 0x47c7b4fa => 214
	i32 1208641965, ; 207: System.Diagnostics.Process => 0x480a69ad => 29
	i32 1219128291, ; 208: System.IO.IsolatedStorage => 0x48aa6be3 => 52
	i32 1221286664, ; 209: Square.OkHttp3 => 0x48cb5b08 => 200
	i32 1230765884, ; 210: Xamarin.Grpc.Stub => 0x495bff3c => 337
	i32 1234928153, ; 211: nb/Microsoft.Maui.Controls.resources.dll => 0x499b8219 => 368
	i32 1243150071, ; 212: Xamarin.AndroidX.Window.Extensions.Core.Core.dll => 0x4a18f6f7 => 274
	i32 1246548578, ; 213: Xamarin.AndroidX.Collection.Jvm.dll => 0x4a4cd262 => 219
	i32 1253011324, ; 214: Microsoft.Win32.Registry => 0x4aaf6f7c => 5
	i32 1253601063, ; 215: Xamarin.GooglePlayServices.Measurement.Impl.dll => 0x4ab86f27 => 326
	i32 1260983243, ; 216: cs\Microsoft.Maui.Controls.resources => 0x4b2913cb => 352
	i32 1263886435, ; 217: Xamarin.Google.Guava.dll => 0x4b556063 => 314
	i32 1264511973, ; 218: Xamarin.AndroidX.Startup.StartupRuntime.dll => 0x4b5eebe5 => 264
	i32 1264890200, ; 219: Xamarin.KotlinX.Coroutines.Core.dll => 0x4b64b158 => 346
	i32 1267360935, ; 220: Xamarin.AndroidX.VectorDrawable => 0x4b8a64a7 => 268
	i32 1271773322, ; 221: Plugin.Firebase.RemoteConfig.dll => 0x4bcdb88a => 198
	i32 1273260888, ; 222: Xamarin.AndroidX.Collection.Ktx => 0x4be46b58 => 220
	i32 1275534314, ; 223: Xamarin.KotlinX.Coroutines.Android => 0x4c071bea => 345
	i32 1278448581, ; 224: Xamarin.AndroidX.Annotation.Jvm => 0x4c3393c5 => 211
	i32 1293217323, ; 225: Xamarin.AndroidX.DrawerLayout.dll => 0x4d14ee2b => 231
	i32 1309188875, ; 226: System.Private.DataContractSerialization => 0x4e08a30b => 85
	i32 1316849161, ; 227: Xamarin.Io.PerfMark.PerfMarkApi => 0x4e7d8609 => 339
	i32 1322716291, ; 228: Xamarin.AndroidX.Window.dll => 0x4ed70c83 => 273
	i32 1324164729, ; 229: System.Linq => 0x4eed2679 => 61
	i32 1333047053, ; 230: Xamarin.Firebase.Common => 0x4f74af0d => 282
	i32 1335329327, ; 231: System.Runtime.Serialization.Json.dll => 0x4f97822f => 112
	i32 1364015309, ; 232: System.IO => 0x514d38cd => 57
	i32 1373134921, ; 233: zh-Hans\Microsoft.Maui.Controls.resources => 0x51d86049 => 382
	i32 1376866003, ; 234: Xamarin.AndroidX.SavedState => 0x52114ed3 => 260
	i32 1378549593, ; 235: Xamarin.GooglePlayServices.Measurement.Base.dll => 0x522aff59 => 325
	i32 1379779777, ; 236: System.Resources.ResourceManager => 0x523dc4c1 => 99
	i32 1379897097, ; 237: Xamarin.JavaX.Inject => 0x523f8f09 => 340
	i32 1402170036, ; 238: System.Configuration.dll => 0x53936ab4 => 19
	i32 1406073936, ; 239: Xamarin.AndroidX.CoordinatorLayout => 0x53cefc50 => 224
	i32 1406299041, ; 240: Xamarin.Google.Guava.FailureAccess => 0x53d26ba1 => 315
	i32 1408764838, ; 241: System.Runtime.Serialization.Formatters.dll => 0x53f80ba6 => 111
	i32 1411638395, ; 242: System.Runtime.CompilerServices.Unsafe => 0x5423e47b => 101
	i32 1411702249, ; 243: Xamarin.Firebase.Auth.Interop.dll => 0x5424dde9 => 281
	i32 1422545099, ; 244: System.Runtime.CompilerServices.VisualC => 0x54ca50cb => 102
	i32 1430672901, ; 245: ar\Microsoft.Maui.Controls.resources => 0x55465605 => 350
	i32 1434145427, ; 246: System.Runtime.Handles => 0x557b5293 => 104
	i32 1435222561, ; 247: Xamarin.Google.Crypto.Tink.Android.dll => 0x558bc221 => 311
	i32 1437471006, ; 248: MauiFirbase => 0x55ae111e => 0
	i32 1439761251, ; 249: System.Net.Quic.dll => 0x55d10363 => 71
	i32 1452070440, ; 250: System.Formats.Asn1.dll => 0x568cd628 => 38
	i32 1453312822, ; 251: System.Diagnostics.Tools.dll => 0x569fcb36 => 32
	i32 1457743152, ; 252: System.Runtime.Extensions.dll => 0x56e36530 => 103
	i32 1458022317, ; 253: System.Net.Security.dll => 0x56e7a7ad => 73
	i32 1461004990, ; 254: es\Microsoft.Maui.Controls.resources => 0x57152abe => 356
	i32 1461234159, ; 255: System.Collections.Immutable.dll => 0x5718a9ef => 9
	i32 1461719063, ; 256: System.Security.Cryptography.OpenSsl => 0x57201017 => 123
	i32 1462112819, ; 257: System.IO.Compression.dll => 0x57261233 => 46
	i32 1469204771, ; 258: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x57924923 => 213
	i32 1470490898, ; 259: Microsoft.Extensions.Primitives => 0x57a5e912 => 182
	i32 1479771757, ; 260: System.Collections.Immutable => 0x5833866d => 9
	i32 1480492111, ; 261: System.IO.Compression.Brotli.dll => 0x583e844f => 43
	i32 1487239319, ; 262: Microsoft.Win32.Primitives => 0x58a57897 => 4
	i32 1490025113, ; 263: Xamarin.AndroidX.SavedState.SavedState.Ktx.dll => 0x58cffa99 => 261
	i32 1493001747, ; 264: hi/Microsoft.Maui.Controls.resources.dll => 0x58fd6613 => 360
	i32 1514721132, ; 265: el/Microsoft.Maui.Controls.resources.dll => 0x5a48cf6c => 355
	i32 1518347465, ; 266: Xamarin.Firebase.Config.dll => 0x5a8024c9 => 285
	i32 1531040989, ; 267: Xamarin.Firebase.Iid.Interop.dll => 0x5b41d4dd => 296
	i32 1536373174, ; 268: System.Diagnostics.TextWriterTraceListener => 0x5b9331b6 => 31
	i32 1543031311, ; 269: System.Text.RegularExpressions.dll => 0x5bf8ca0f => 138
	i32 1543355203, ; 270: System.Reflection.Emit.dll => 0x5bfdbb43 => 92
	i32 1544135863, ; 271: Xamarin.Grpc.Api.dll => 0x5c09a4b7 => 332
	i32 1550322496, ; 272: System.Reflection.Extensions.dll => 0x5c680b40 => 93
	i32 1551623176, ; 273: sk/Microsoft.Maui.Controls.resources.dll => 0x5c7be408 => 375
	i32 1565862583, ; 274: System.IO.FileSystem.Primitives => 0x5d552ab7 => 49
	i32 1566207040, ; 275: System.Threading.Tasks.Dataflow.dll => 0x5d5a6c40 => 141
	i32 1573704789, ; 276: System.Runtime.Serialization.Json => 0x5dccd455 => 112
	i32 1580037396, ; 277: System.Threading.Overlapped => 0x5e2d7514 => 140
	i32 1582372066, ; 278: Xamarin.AndroidX.DocumentFile.dll => 0x5e5114e2 => 230
	i32 1592978981, ; 279: System.Runtime.Serialization.dll => 0x5ef2ee25 => 115
	i32 1597949149, ; 280: Xamarin.Google.ErrorProne.Annotations => 0x5f3ec4dd => 313
	i32 1601112923, ; 281: System.Xml.Serialization => 0x5f6f0b5b => 157
	i32 1603525486, ; 282: Microsoft.Maui.Controls.HotReload.Forms.dll => 0x5f93db6e => 384
	i32 1604827217, ; 283: System.Net.WebClient => 0x5fa7b851 => 76
	i32 1618516317, ; 284: System.Net.WebSockets.Client.dll => 0x6078995d => 79
	i32 1622152042, ; 285: Xamarin.AndroidX.Loader.dll => 0x60b0136a => 250
	i32 1622358360, ; 286: System.Dynamic.Runtime => 0x60b33958 => 37
	i32 1624863272, ; 287: Xamarin.AndroidX.ViewPager2 => 0x60d97228 => 272
	i32 1635184631, ; 288: Xamarin.AndroidX.Emoji2.ViewsHelper => 0x6176eff7 => 234
	i32 1636350590, ; 289: Xamarin.AndroidX.CursorAdapter => 0x6188ba7e => 227
	i32 1639515021, ; 290: System.Net.Http.dll => 0x61b9038d => 64
	i32 1639986890, ; 291: System.Text.RegularExpressions => 0x61c036ca => 138
	i32 1641389582, ; 292: System.ComponentModel.EventBasedAsync.dll => 0x61d59e0e => 15
	i32 1648092886, ; 293: Xamarin.Firebase.Storage.Common.dll => 0x623be6d6 => 303
	i32 1657153582, ; 294: System.Runtime => 0x62c6282e => 116
	i32 1658241508, ; 295: Xamarin.AndroidX.Tracing.Tracing.dll => 0x62d6c1e4 => 266
	i32 1658251792, ; 296: Xamarin.Google.Android.Material.dll => 0x62d6ea10 => 307
	i32 1664238415, ; 297: Xamarin.Firebase.Database.Collection => 0x6332434f => 287
	i32 1670060433, ; 298: Xamarin.AndroidX.ConstraintLayout => 0x638b1991 => 222
	i32 1675553242, ; 299: System.IO.FileSystem.DriveInfo.dll => 0x63dee9da => 48
	i32 1677501392, ; 300: System.Net.Primitives.dll => 0x63fca3d0 => 70
	i32 1678508291, ; 301: System.Net.WebSockets => 0x640c0103 => 80
	i32 1679769178, ; 302: System.Security.Cryptography => 0x641f3e5a => 126
	i32 1691477237, ; 303: System.Reflection.Metadata => 0x64d1e4f5 => 94
	i32 1696967625, ; 304: System.Security.Cryptography.Csp => 0x6525abc9 => 121
	i32 1701541528, ; 305: System.Diagnostics.Debug.dll => 0x656b7698 => 26
	i32 1701606402, ; 306: Plugin.Firebase.DynamicLinks => 0x656c7402 => 195
	i32 1720223769, ; 307: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx => 0x66888819 => 243
	i32 1726116996, ; 308: System.Reflection.dll => 0x66e27484 => 97
	i32 1728033016, ; 309: System.Diagnostics.FileVersionInfo.dll => 0x66ffb0f8 => 28
	i32 1729485958, ; 310: Xamarin.AndroidX.CardView.dll => 0x6715dc86 => 217
	i32 1736233607, ; 311: ro/Microsoft.Maui.Controls.resources.dll => 0x677cd287 => 373
	i32 1743415430, ; 312: ca\Microsoft.Maui.Controls.resources => 0x67ea6886 => 351
	i32 1744735666, ; 313: System.Transactions.Local.dll => 0x67fe8db2 => 149
	i32 1746316138, ; 314: Mono.Android.Export => 0x6816ab6a => 169
	i32 1748729059, ; 315: Xamarin.GoogleAndroid.Annotations => 0x683b7ce3 => 317
	i32 1750313021, ; 316: Microsoft.Win32.Primitives.dll => 0x6853a83d => 4
	i32 1758240030, ; 317: System.Resources.Reader.dll => 0x68cc9d1e => 98
	i32 1763938596, ; 318: System.Diagnostics.TraceSource.dll => 0x69239124 => 33
	i32 1765942094, ; 319: System.Reflection.Extensions => 0x6942234e => 93
	i32 1766324549, ; 320: Xamarin.AndroidX.SwipeRefreshLayout => 0x6947f945 => 265
	i32 1770582343, ; 321: Microsoft.Extensions.Logging.dll => 0x6988f147 => 178
	i32 1776026572, ; 322: System.Core.dll => 0x69dc03cc => 21
	i32 1777075843, ; 323: System.Globalization.Extensions.dll => 0x69ec0683 => 41
	i32 1780572499, ; 324: Mono.Android.Runtime.dll => 0x6a216153 => 170
	i32 1782862114, ; 325: ms\Microsoft.Maui.Controls.resources => 0x6a445122 => 367
	i32 1788241197, ; 326: Xamarin.AndroidX.Fragment => 0x6a96652d => 236
	i32 1793755602, ; 327: he\Microsoft.Maui.Controls.resources => 0x6aea89d2 => 359
	i32 1808609942, ; 328: Xamarin.AndroidX.Loader => 0x6bcd3296 => 250
	i32 1813058853, ; 329: Xamarin.Kotlin.StdLib.dll => 0x6c111525 => 342
	i32 1813201214, ; 330: Xamarin.Google.Android.Material => 0x6c13413e => 307
	i32 1818569960, ; 331: Xamarin.AndroidX.Navigation.UI.dll => 0x6c652ce8 => 255
	i32 1818787751, ; 332: Microsoft.VisualBasic.Core => 0x6c687fa7 => 2
	i32 1824175904, ; 333: System.Text.Encoding.Extensions => 0x6cbab720 => 134
	i32 1824722060, ; 334: System.Runtime.Serialization.Formatters => 0x6cc30c8c => 111
	i32 1827303595, ; 335: Microsoft.VisualStudio.DesignTools.TapContract => 0x6cea70ab => 386
	i32 1828688058, ; 336: Microsoft.Extensions.Logging.Abstractions.dll => 0x6cff90ba => 179
	i32 1842015223, ; 337: uk/Microsoft.Maui.Controls.resources.dll => 0x6dcaebf7 => 379
	i32 1847515442, ; 338: Xamarin.Android.Glide.Annotations => 0x6e1ed932 => 204
	i32 1853025655, ; 339: sv\Microsoft.Maui.Controls.resources => 0x6e72ed77 => 376
	i32 1858542181, ; 340: System.Linq.Expressions => 0x6ec71a65 => 58
	i32 1870277092, ; 341: System.Reflection.Primitives => 0x6f7a29e4 => 95
	i32 1875053220, ; 342: Xamarin.Firebase.Auth.Interop => 0x6fc30aa4 => 281
	i32 1875935024, ; 343: fr\Microsoft.Maui.Controls.resources => 0x6fd07f30 => 358
	i32 1876173635, ; 344: Xamarin.Firebase.Encoders.Proto => 0x6fd42343 => 292
	i32 1879696579, ; 345: System.Formats.Tar.dll => 0x7009e4c3 => 39
	i32 1885316902, ; 346: Xamarin.AndroidX.Arch.Core.Runtime.dll => 0x705fa726 => 215
	i32 1885918049, ; 347: Microsoft.VisualStudio.DesignTools.TapContract.dll => 0x7068d361 => 386
	i32 1888955245, ; 348: System.Diagnostics.Contracts => 0x70972b6d => 25
	i32 1889954781, ; 349: System.Reflection.Metadata.dll => 0x70a66bdd => 94
	i32 1898237753, ; 350: System.Reflection.DispatchProxy => 0x7124cf39 => 89
	i32 1900610850, ; 351: System.Resources.ResourceManager.dll => 0x71490522 => 99
	i32 1908813208, ; 352: Xamarin.GooglePlayServices.Basement => 0x71c62d98 => 321
	i32 1910275211, ; 353: System.Collections.NonGeneric.dll => 0x71dc7c8b => 10
	i32 1933215285, ; 354: Xamarin.Firebase.Messaging.dll => 0x733a8635 => 300
	i32 1939592360, ; 355: System.Private.Xml.Linq => 0x739bd4a8 => 87
	i32 1943407207, ; 356: Plugin.Firebase.Auth => 0x73d60a67 => 191
	i32 1949618224, ; 357: Plugin.Firebase.DynamicLinks.dll => 0x7434d030 => 195
	i32 1956758971, ; 358: System.Resources.Writer => 0x74a1c5bb => 100
	i32 1961813231, ; 359: Xamarin.AndroidX.Security.SecurityCrypto.dll => 0x74eee4ef => 262
	i32 1968388702, ; 360: Microsoft.Extensions.Configuration.dll => 0x75533a5e => 174
	i32 1985761444, ; 361: Xamarin.Android.Glide.GifDecoder => 0x765c50a4 => 206
	i32 2003115576, ; 362: el\Microsoft.Maui.Controls.resources => 0x77651e38 => 355
	i32 2011961780, ; 363: System.Buffers.dll => 0x77ec19b4 => 7
	i32 2019465201, ; 364: Xamarin.AndroidX.Lifecycle.ViewModel => 0x785e97f1 => 247
	i32 2025202353, ; 365: ar/Microsoft.Maui.Controls.resources.dll => 0x78b622b1 => 350
	i32 2031763787, ; 366: Xamarin.Android.Glide => 0x791a414b => 203
	i32 2045470958, ; 367: System.Private.Xml => 0x79eb68ee => 88
	i32 2048146308, ; 368: Xamarin.Firebase.Analytics.dll => 0x7a143b84 => 277
	i32 2055257422, ; 369: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x7a80bd4e => 242
	i32 2060060697, ; 370: System.Windows.dll => 0x7aca0819 => 154
	i32 2066184531, ; 371: de\Microsoft.Maui.Controls.resources => 0x7b277953 => 354
	i32 2070888862, ; 372: System.Diagnostics.TraceSource => 0x7b6f419e => 33
	i32 2079903147, ; 373: System.Runtime.dll => 0x7bf8cdab => 116
	i32 2083657273, ; 374: Xamarin.Firebase.ProtoliteWellKnownTypes => 0x7c321639 => 301
	i32 2086218969, ; 375: Xamarin.Google.Android.Play.Integrity.dll => 0x7c592cd9 => 308
	i32 2090596640, ; 376: System.Numerics.Vectors => 0x7c9bf920 => 82
	i32 2099092933, ; 377: Plugin.Firebase.dll => 0x7d1d9dc5 => 189
	i32 2101093318, ; 378: Xamarin.GooglePlayServices.Ads.Identifier.dll => 0x7d3c23c6 => 318
	i32 2124230737, ; 379: Xamarin.Google.Android.DataTransport.TransportBackendCct.dll => 0x7e9d3051 => 305
	i32 2127167465, ; 380: System.Console => 0x7ec9ffe9 => 20
	i32 2129483829, ; 381: Xamarin.GooglePlayServices.Base.dll => 0x7eed5835 => 320
	i32 2142473426, ; 382: System.Collections.Specialized => 0x7fb38cd2 => 11
	i32 2143790110, ; 383: System.Xml.XmlSerializer.dll => 0x7fc7a41e => 162
	i32 2146852085, ; 384: Microsoft.VisualBasic.dll => 0x7ff65cf5 => 3
	i32 2159891885, ; 385: Microsoft.Maui => 0x80bd55ad => 186
	i32 2169148018, ; 386: hu\Microsoft.Maui.Controls.resources => 0x814a9272 => 362
	i32 2174878672, ; 387: Xamarin.Firebase.Annotations => 0x81a203d0 => 278
	i32 2181898931, ; 388: Microsoft.Extensions.Options.dll => 0x820d22b3 => 181
	i32 2191887180, ; 389: Xamarin.GooglePlayServices.Measurement.Api.dll => 0x82a58b4c => 324
	i32 2192057212, ; 390: Microsoft.Extensions.Logging.Abstractions => 0x82a8237c => 179
	i32 2193016926, ; 391: System.ObjectModel.dll => 0x82b6c85e => 84
	i32 2195564014, ; 392: Xamarin.Grpc.Context => 0x82dda5ee => 333
	i32 2201107256, ; 393: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x83323b38 => 347
	i32 2201231467, ; 394: System.Net.Http => 0x8334206b => 64
	i32 2207618523, ; 395: it\Microsoft.Maui.Controls.resources => 0x839595db => 364
	i32 2212189310, ; 396: Plugin.Firebase.Storage => 0x83db547e => 199
	i32 2217644978, ; 397: Xamarin.AndroidX.VectorDrawable.Animated.dll => 0x842e93b2 => 269
	i32 2222056684, ; 398: System.Threading.Tasks.Parallel => 0x8471e4ec => 143
	i32 2225853105, ; 399: Xamarin.Firebase.Common.Ktx => 0x84abd2b1 => 283
	i32 2243920916, ; 400: Xamarin.Firebase.Functions => 0x85bf8414 => 294
	i32 2244775296, ; 401: Xamarin.AndroidX.LocalBroadcastManager => 0x85cc8d80 => 251
	i32 2252106437, ; 402: System.Xml.Serialization.dll => 0x863c6ac5 => 157
	i32 2256313426, ; 403: System.Globalization.Extensions => 0x867c9c52 => 41
	i32 2265110946, ; 404: System.Security.AccessControl.dll => 0x8702d9a2 => 117
	i32 2266799131, ; 405: Microsoft.Extensions.Configuration.Abstractions => 0x871c9c1b => 175
	i32 2267999099, ; 406: Xamarin.Android.Glide.DiskLruCache.dll => 0x872eeb7b => 205
	i32 2270573516, ; 407: fr/Microsoft.Maui.Controls.resources.dll => 0x875633cc => 358
	i32 2279755925, ; 408: Xamarin.AndroidX.RecyclerView.dll => 0x87e25095 => 258
	i32 2293034957, ; 409: System.ServiceModel.Web.dll => 0x88acefcd => 131
	i32 2295906218, ; 410: System.Net.Sockets => 0x88d8bfaa => 75
	i32 2298471582, ; 411: System.Net.Mail => 0x88ffe49e => 66
	i32 2303942373, ; 412: nb\Microsoft.Maui.Controls.resources => 0x89535ee5 => 368
	i32 2305348475, ; 413: Xamarin.Firebase.Storage.dll => 0x8968d37b => 302
	i32 2305521784, ; 414: System.Private.CoreLib.dll => 0x896b7878 => 172
	i32 2315684594, ; 415: Xamarin.AndroidX.Annotation.dll => 0x8a068af2 => 209
	i32 2320631194, ; 416: System.Threading.Tasks.Parallel.dll => 0x8a52059a => 143
	i32 2340441535, ; 417: System.Runtime.InteropServices.RuntimeInformation.dll => 0x8b804dbf => 106
	i32 2344264397, ; 418: System.ValueTuple => 0x8bbaa2cd => 151
	i32 2353062107, ; 419: System.Net.Primitives => 0x8c40e0db => 70
	i32 2357191037, ; 420: Xamarin.GooglePlayServices.Measurement.Sdk => 0x8c7fe17d => 327
	i32 2368005991, ; 421: System.Xml.ReaderWriter.dll => 0x8d24e767 => 156
	i32 2371007202, ; 422: Microsoft.Extensions.Configuration => 0x8d52b2e2 => 174
	i32 2378619854, ; 423: System.Security.Cryptography.Csp.dll => 0x8dc6dbce => 121
	i32 2382033717, ; 424: Xamarin.Firebase.Auth.dll => 0x8dfaf335 => 280
	i32 2383496789, ; 425: System.Security.Principal.Windows.dll => 0x8e114655 => 127
	i32 2395872292, ; 426: id\Microsoft.Maui.Controls.resources => 0x8ece1c24 => 363
	i32 2401565422, ; 427: System.Web.HttpUtility => 0x8f24faee => 152
	i32 2403452196, ; 428: Xamarin.AndroidX.Emoji2.dll => 0x8f41c524 => 233
	i32 2409983638, ; 429: Microsoft.VisualStudio.DesignTools.MobileTapContracts.dll => 0x8fa56e96 => 385
	i32 2421380589, ; 430: System.Threading.Tasks.Dataflow => 0x905355ed => 141
	i32 2423080555, ; 431: Xamarin.AndroidX.Collection.Ktx.dll => 0x906d466b => 220
	i32 2427813419, ; 432: hi\Microsoft.Maui.Controls.resources => 0x90b57e2b => 360
	i32 2435356389, ; 433: System.Console.dll => 0x912896e5 => 20
	i32 2435904999, ; 434: System.ComponentModel.DataAnnotations.dll => 0x9130f5e7 => 14
	i32 2449790861, ; 435: Xamarin.Firebase.Crashlytics.dll => 0x9204d78d => 286
	i32 2454642406, ; 436: System.Text.Encoding.dll => 0x924edee6 => 135
	i32 2458678730, ; 437: System.Net.Sockets.dll => 0x928c75ca => 75
	i32 2459001652, ; 438: System.Linq.Parallel.dll => 0x92916334 => 59
	i32 2465532216, ; 439: Xamarin.AndroidX.ConstraintLayout.Core.dll => 0x92f50938 => 223
	i32 2471841756, ; 440: netstandard.dll => 0x93554fdc => 167
	i32 2475788418, ; 441: Java.Interop.dll => 0x93918882 => 168
	i32 2480646305, ; 442: Microsoft.Maui.Controls => 0x93dba8a1 => 184
	i32 2483661569, ; 443: Xamarin.Firebase.Measurement.Connector => 0x9409ab01 => 299
	i32 2483742551, ; 444: Xamarin.Firebase.Messaging => 0x940ae757 => 300
	i32 2483903535, ; 445: System.ComponentModel.EventBasedAsync => 0x940d5c2f => 15
	i32 2484371297, ; 446: System.Net.ServicePoint => 0x94147f61 => 74
	i32 2486410006, ; 447: Xamarin.GooglePlayServices.CloudMessaging => 0x94339b16 => 322
	i32 2490993605, ; 448: System.AppContext.dll => 0x94798bc5 => 6
	i32 2501346920, ; 449: System.Data.DataSetExtensions => 0x95178668 => 23
	i32 2505896520, ; 450: Xamarin.AndroidX.Lifecycle.Runtime.dll => 0x955cf248 => 245
	i32 2522472828, ; 451: Xamarin.Android.Glide.dll => 0x9659e17c => 203
	i32 2534138912, ; 452: Xamarin.Firebase.Crashlytics => 0x970be420 => 286
	i32 2535140139, ; 453: Xamarin.GooglePlayServices.Measurement.Sdk.Api => 0x971b2b2b => 328
	i32 2538310050, ; 454: System.Reflection.Emit.Lightweight.dll => 0x974b89a2 => 91
	i32 2550873716, ; 455: hr\Microsoft.Maui.Controls.resources => 0x980b3e74 => 361
	i32 2561374756, ; 456: Xamarin.Google.Android.Recaptcha.dll => 0x98ab7a24 => 309
	i32 2562349572, ; 457: Microsoft.CSharp => 0x98ba5a04 => 1
	i32 2570120770, ; 458: System.Text.Encodings.Web => 0x9930ee42 => 136
	i32 2581783588, ; 459: Xamarin.AndroidX.Lifecycle.Runtime.Ktx => 0x99e2e424 => 246
	i32 2581819634, ; 460: Xamarin.AndroidX.VectorDrawable.dll => 0x99e370f2 => 268
	i32 2585220780, ; 461: System.Text.Encoding.Extensions.dll => 0x9a1756ac => 134
	i32 2585805581, ; 462: System.Net.Ping => 0x9a20430d => 69
	i32 2589602615, ; 463: System.Threading.ThreadPool => 0x9a5a3337 => 146
	i32 2591433303, ; 464: Xamarin.Grpc.Core.dll => 0x9a762257 => 334
	i32 2593496499, ; 465: pl\Microsoft.Maui.Controls.resources => 0x9a959db3 => 370
	i32 2593964533, ; 466: Xamarin.Google.Dagger => 0x9a9cc1f5 => 312
	i32 2605712449, ; 467: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x9b500441 => 347
	i32 2615233544, ; 468: Xamarin.AndroidX.Fragment.Ktx => 0x9be14c08 => 237
	i32 2616218305, ; 469: Microsoft.Extensions.Logging.Debug.dll => 0x9bf052c1 => 180
	i32 2617129537, ; 470: System.Private.Xml.dll => 0x9bfe3a41 => 88
	i32 2618712057, ; 471: System.Reflection.TypeExtensions.dll => 0x9c165ff9 => 96
	i32 2620111890, ; 472: Xamarin.Firebase.Encoders.dll => 0x9c2bbc12 => 290
	i32 2620871830, ; 473: Xamarin.AndroidX.CursorAdapter.dll => 0x9c375496 => 227
	i32 2621637141, ; 474: Plugin.Firebase.Auth.dll => 0x9c430215 => 191
	i32 2623491480, ; 475: Xamarin.Firebase.Installations.InterOp => 0x9c5f4d98 => 298
	i32 2624644809, ; 476: Xamarin.AndroidX.DynamicAnimation => 0x9c70e6c9 => 232
	i32 2626831493, ; 477: ja\Microsoft.Maui.Controls.resources => 0x9c924485 => 365
	i32 2627185994, ; 478: System.Diagnostics.TextWriterTraceListener.dll => 0x9c97ad4a => 31
	i32 2629843544, ; 479: System.IO.Compression.ZipFile.dll => 0x9cc03a58 => 45
	i32 2633051222, ; 480: Xamarin.AndroidX.Lifecycle.LiveData => 0x9cf12c56 => 241
	i32 2639764100, ; 481: Xamarin.Firebase.Encoders => 0x9d579a84 => 290
	i32 2640452924, ; 482: Xamarin.Grpc.Protobuf.Lite => 0x9d621d3c => 336
	i32 2652665316, ; 483: Xamarin.CodeHaus.Mojo.AnimalSnifferAnnotations.dll => 0x9e1c75e4 => 275
	i32 2663391936, ; 484: Xamarin.Android.Glide.DiskLruCache => 0x9ec022c0 => 205
	i32 2663698177, ; 485: System.Runtime.Loader => 0x9ec4cf01 => 109
	i32 2664396074, ; 486: System.Xml.XDocument.dll => 0x9ecf752a => 158
	i32 2665622720, ; 487: System.Drawing.Primitives => 0x9ee22cc0 => 35
	i32 2671474046, ; 488: Xamarin.KotlinX.Coroutines.Core => 0x9f3b757e => 346
	i32 2676780864, ; 489: System.Data.Common.dll => 0x9f8c6f40 => 22
	i32 2686887180, ; 490: System.Runtime.Serialization.Xml.dll => 0xa026a50c => 114
	i32 2693849962, ; 491: System.IO.dll => 0xa090e36a => 57
	i32 2701096212, ; 492: Xamarin.AndroidX.Tracing.Tracing => 0xa0ff7514 => 266
	i32 2715334215, ; 493: System.Threading.Tasks.dll => 0xa1d8b647 => 144
	i32 2715831284, ; 494: Xamarin.Firebase.ProtoliteWellKnownTypes.dll => 0xa1e04bf4 => 301
	i32 2717744543, ; 495: System.Security.Claims => 0xa1fd7d9f => 118
	i32 2719963679, ; 496: System.Security.Cryptography.Cng.dll => 0xa21f5a1f => 120
	i32 2724373263, ; 497: System.Runtime.Numerics.dll => 0xa262a30f => 110
	i32 2732626843, ; 498: Xamarin.AndroidX.Activity => 0xa2e0939b => 207
	i32 2735172069, ; 499: System.Threading.Channels => 0xa30769e5 => 139
	i32 2737747696, ; 500: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0xa32eb6f0 => 213
	i32 2740948882, ; 501: System.IO.Pipes.AccessControl => 0xa35f8f92 => 54
	i32 2748088231, ; 502: System.Runtime.InteropServices.JavaScript => 0xa3cc7fa7 => 105
	i32 2752363754, ; 503: Xamarin.Firebase.Firestore.dll => 0xa40dbcea => 293
	i32 2752995522, ; 504: pt-BR\Microsoft.Maui.Controls.resources => 0xa41760c2 => 371
	i32 2758225723, ; 505: Microsoft.Maui.Controls.Xaml => 0xa4672f3b => 185
	i32 2760209227, ; 506: Plugin.Firebase => 0xa485734b => 189
	i32 2762169073, ; 507: Plugin.Firebase.Analytics.dll => 0xa4a35af1 => 190
	i32 2764765095, ; 508: Microsoft.Maui.dll => 0xa4caf7a7 => 186
	i32 2765528135, ; 509: Xamarin.Io.PerfMark.PerfMarkApi.dll => 0xa4d69c47 => 339
	i32 2765824710, ; 510: System.Text.Encoding.CodePages.dll => 0xa4db22c6 => 133
	i32 2767811655, ; 511: Xamarin.Firebase.Dynamic.Links => 0xa4f97447 => 289
	i32 2770495804, ; 512: Xamarin.Jetbrains.Annotations.dll => 0xa522693c => 341
	i32 2772412848, ; 513: Xamarin.Google.Dagger.dll => 0xa53fa9b0 => 312
	i32 2778768386, ; 514: Xamarin.AndroidX.ViewPager.dll => 0xa5a0a402 => 271
	i32 2779977773, ; 515: Xamarin.AndroidX.ResourceInspection.Annotation.dll => 0xa5b3182d => 259
	i32 2785988530, ; 516: th\Microsoft.Maui.Controls.resources => 0xa60ecfb2 => 377
	i32 2788224221, ; 517: Xamarin.AndroidX.Fragment.Ktx.dll => 0xa630ecdd => 237
	i32 2790971336, ; 518: Xamarin.GooglePlayServices.Measurement.Base => 0xa65ad7c8 => 325
	i32 2799649579, ; 519: Xamarin.Protobuf.JavaLite.dll => 0xa6df432b => 349
	i32 2801831435, ; 520: Microsoft.Maui.Graphics => 0xa7008e0b => 188
	i32 2803228030, ; 521: System.Xml.XPath.XDocument.dll => 0xa715dd7e => 159
	i32 2804607052, ; 522: Xamarin.Firebase.Components.dll => 0xa72ae84c => 284
	i32 2806116107, ; 523: es/Microsoft.Maui.Controls.resources.dll => 0xa741ef0b => 356
	i32 2810250172, ; 524: Xamarin.AndroidX.CoordinatorLayout.dll => 0xa78103bc => 224
	i32 2819470561, ; 525: System.Xml.dll => 0xa80db4e1 => 163
	i32 2821205001, ; 526: System.ServiceProcess.dll => 0xa8282c09 => 132
	i32 2821294376, ; 527: Xamarin.AndroidX.ResourceInspection.Annotation => 0xa8298928 => 259
	i32 2824502124, ; 528: System.Xml.XmlDocument => 0xa85a7b6c => 161
	i32 2831556043, ; 529: nl/Microsoft.Maui.Controls.resources.dll => 0xa8c61dcb => 369
	i32 2838993487, ; 530: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx.dll => 0xa9379a4f => 248
	i32 2847418871, ; 531: Xamarin.GooglePlayServices.Base => 0xa9b829f7 => 320
	i32 2849599387, ; 532: System.Threading.Overlapped.dll => 0xa9d96f9b => 140
	i32 2853208004, ; 533: Xamarin.AndroidX.ViewPager => 0xaa107fc4 => 271
	i32 2855708567, ; 534: Xamarin.AndroidX.Transition => 0xaa36a797 => 267
	i32 2856624150, ; 535: Xamarin.Grpc.Core => 0xaa44a016 => 334
	i32 2861098320, ; 536: Mono.Android.Export.dll => 0xaa88e550 => 169
	i32 2861189240, ; 537: Microsoft.Maui.Essentials => 0xaa8a4878 => 187
	i32 2870099610, ; 538: Xamarin.AndroidX.Activity.Ktx.dll => 0xab123e9a => 208
	i32 2870458124, ; 539: Xamarin.Firebase.AppCheck.Interop => 0xab17b70c => 279
	i32 2870995654, ; 540: Xamarin.Firebase.Iid => 0xab1feac6 => 295
	i32 2875164099, ; 541: Jsr305Binding.dll => 0xab5f85c3 => 310
	i32 2875220617, ; 542: System.Globalization.Calendars.dll => 0xab606289 => 40
	i32 2883826422, ; 543: Xamarin.Firebase.Installations => 0xabe3b2f6 => 297
	i32 2884993177, ; 544: Xamarin.AndroidX.ExifInterface => 0xabf58099 => 235
	i32 2887636118, ; 545: System.Net.dll => 0xac1dd496 => 81
	i32 2899753641, ; 546: System.IO.UnmanagedMemoryStream => 0xacd6baa9 => 56
	i32 2900621748, ; 547: System.Dynamic.Runtime.dll => 0xace3f9b4 => 37
	i32 2901442782, ; 548: System.Reflection => 0xacf080de => 97
	i32 2905242038, ; 549: mscorlib.dll => 0xad2a79b6 => 166
	i32 2909740682, ; 550: System.Private.CoreLib => 0xad6f1e8a => 172
	i32 2914202368, ; 551: Xamarin.Firebase.Iid.Interop => 0xadb33300 => 296
	i32 2916838712, ; 552: Xamarin.AndroidX.ViewPager2.dll => 0xaddb6d38 => 272
	i32 2919462931, ; 553: System.Numerics.Vectors.dll => 0xae037813 => 82
	i32 2921128767, ; 554: Xamarin.AndroidX.Annotation.Experimental.dll => 0xae1ce33f => 210
	i32 2922973698, ; 555: Xamarin.Grpc.Util.dll => 0xae390a02 => 338
	i32 2936416060, ; 556: System.Resources.Reader => 0xaf06273c => 98
	i32 2940926066, ; 557: System.Diagnostics.StackTrace.dll => 0xaf4af872 => 30
	i32 2942453041, ; 558: System.Xml.XPath.XDocument => 0xaf624531 => 159
	i32 2943219317, ; 559: Square.OkIO => 0xaf6df675 => 201
	i32 2959614098, ; 560: System.ComponentModel.dll => 0xb0682092 => 18
	i32 2960379616, ; 561: Xamarin.Google.Guava => 0xb073cee0 => 314
	i32 2968338931, ; 562: System.Security.Principal.Windows => 0xb0ed41f3 => 127
	i32 2972252294, ; 563: System.Security.Cryptography.Algorithms.dll => 0xb128f886 => 119
	i32 2978675010, ; 564: Xamarin.AndroidX.DrawerLayout => 0xb18af942 => 231
	i32 2987532451, ; 565: Xamarin.AndroidX.Security.SecurityCrypto => 0xb21220a3 => 262
	i32 2996846495, ; 566: Xamarin.AndroidX.Lifecycle.Process.dll => 0xb2a03f9f => 244
	i32 3005585190, ; 567: Plugin.Firebase.RemoteConfig => 0xb3259726 => 198
	i32 3016983068, ; 568: Xamarin.AndroidX.Startup.StartupRuntime => 0xb3d3821c => 264
	i32 3023353419, ; 569: WindowsBase.dll => 0xb434b64b => 165
	i32 3024354802, ; 570: Xamarin.AndroidX.Legacy.Support.Core.Utils => 0xb443fdf2 => 239
	i32 3038032645, ; 571: _Microsoft.Android.Resource.Designer.dll => 0xb514b305 => 387
	i32 3039147325, ; 572: Xamarin.GooglePlayServices.Measurement => 0xb525b53d => 323
	i32 3056245963, ; 573: Xamarin.AndroidX.SavedState.SavedState.Ktx => 0xb62a9ccb => 261
	i32 3057625584, ; 574: Xamarin.AndroidX.Navigation.Common => 0xb63fa9f0 => 252
	i32 3058099980, ; 575: Xamarin.GooglePlayServices.Tasks => 0xb646e70c => 330
	i32 3059408633, ; 576: Mono.Android.Runtime => 0xb65adef9 => 170
	i32 3059793426, ; 577: System.ComponentModel.Primitives => 0xb660be12 => 16
	i32 3071899978, ; 578: Xamarin.Firebase.Common.dll => 0xb719794a => 282
	i32 3075834255, ; 579: System.Threading.Tasks => 0xb755818f => 144
	i32 3077302341, ; 580: hu/Microsoft.Maui.Controls.resources.dll => 0xb76be845 => 362
	i32 3090735792, ; 581: System.Security.Cryptography.X509Certificates.dll => 0xb838e2b0 => 125
	i32 3097728972, ; 582: Xamarin.Firebase.Config => 0xb8a397cc => 285
	i32 3099732863, ; 583: System.Security.Claims.dll => 0xb8c22b7f => 118
	i32 3103600923, ; 584: System.Formats.Asn1 => 0xb8fd311b => 38
	i32 3106737866, ; 585: Xamarin.Firebase.Datatransport.dll => 0xb92d0eca => 288
	i32 3111772706, ; 586: System.Runtime.Serialization => 0xb979e222 => 115
	i32 3112849855, ; 587: Xamarin.GooglePlayServices.Measurement.Sdk.Api.dll => 0xb98a51bf => 328
	i32 3121463068, ; 588: System.IO.FileSystem.AccessControl.dll => 0xba0dbf1c => 47
	i32 3124832203, ; 589: System.Threading.Tasks.Extensions => 0xba4127cb => 142
	i32 3132293585, ; 590: System.Security.AccessControl => 0xbab301d1 => 117
	i32 3147165239, ; 591: System.Diagnostics.Tracing.dll => 0xbb95ee37 => 34
	i32 3148237826, ; 592: GoogleGson.dll => 0xbba64c02 => 173
	i32 3150271759, ; 593: Xamarin.KotlinX.Coroutines.Play.Services.dll => 0xbbc5550f => 348
	i32 3155362983, ; 594: Xamarin.Google.Android.DataTransport.TransportApi => 0xbc1304a7 => 304
	i32 3159123045, ; 595: System.Reflection.Primitives.dll => 0xbc4c6465 => 95
	i32 3160747431, ; 596: System.IO.MemoryMappedFiles => 0xbc652da7 => 53
	i32 3178803400, ; 597: Xamarin.AndroidX.Navigation.Fragment.dll => 0xbd78b0c8 => 253
	i32 3192346100, ; 598: System.Security.SecureString => 0xbe4755f4 => 129
	i32 3193515020, ; 599: System.Web => 0xbe592c0c => 153
	i32 3204380047, ; 600: System.Data.dll => 0xbefef58f => 24
	i32 3209718065, ; 601: System.Xml.XmlDocument.dll => 0xbf506931 => 161
	i32 3211777861, ; 602: Xamarin.AndroidX.DocumentFile => 0xbf6fd745 => 230
	i32 3217536604, ; 603: Square.OkHttp3.dll => 0xbfc7b65c => 200
	i32 3220365878, ; 604: System.Threading => 0xbff2e236 => 148
	i32 3222740722, ; 605: Xamarin.Protobuf.JavaLite => 0xc0171ef2 => 349
	i32 3226221578, ; 606: System.Runtime.Handles.dll => 0xc04c3c0a => 104
	i32 3230271625, ; 607: Square.OkIO.JVM => 0xc08a0889 => 202
	i32 3230466174, ; 608: Xamarin.GooglePlayServices.Basement.dll => 0xc08d007e => 321
	i32 3251039220, ; 609: System.Reflection.DispatchProxy.dll => 0xc1c6ebf4 => 89
	i32 3258312781, ; 610: Xamarin.AndroidX.CardView => 0xc235e84d => 217
	i32 3265493905, ; 611: System.Linq.Queryable.dll => 0xc2a37b91 => 60
	i32 3265893370, ; 612: System.Threading.Tasks.Extensions.dll => 0xc2a993fa => 142
	i32 3277815716, ; 613: System.Resources.Writer.dll => 0xc35f7fa4 => 100
	i32 3279906254, ; 614: Microsoft.Win32.Registry.dll => 0xc37f65ce => 5
	i32 3280506390, ; 615: System.ComponentModel.Annotations.dll => 0xc3888e16 => 13
	i32 3290505561, ; 616: Plugin.Firebase.Functions.dll => 0xc4212159 => 197
	i32 3290767353, ; 617: System.Security.Cryptography.Encoding => 0xc4251ff9 => 122
	i32 3299363146, ; 618: System.Text.Encoding => 0xc4a8494a => 135
	i32 3303498502, ; 619: System.Diagnostics.FileVersionInfo => 0xc4e76306 => 28
	i32 3305363605, ; 620: fi\Microsoft.Maui.Controls.resources => 0xc503d895 => 357
	i32 3316684772, ; 621: System.Net.Requests.dll => 0xc5b097e4 => 72
	i32 3317135071, ; 622: Xamarin.AndroidX.CustomView.dll => 0xc5b776df => 228
	i32 3317144872, ; 623: System.Data => 0xc5b79d28 => 24
	i32 3331531814, ; 624: Xamarin.GooglePlayServices.Stats.dll => 0xc6932426 => 329
	i32 3340431453, ; 625: Xamarin.AndroidX.Arch.Core.Runtime => 0xc71af05d => 215
	i32 3345895724, ; 626: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller.dll => 0xc76e512c => 257
	i32 3346324047, ; 627: Xamarin.AndroidX.Navigation.Runtime => 0xc774da4f => 254
	i32 3357674450, ; 628: ru\Microsoft.Maui.Controls.resources => 0xc8220bd2 => 374
	i32 3358260929, ; 629: System.Text.Json => 0xc82afec1 => 137
	i32 3361326032, ; 630: Xamarin.Firebase.Abt => 0xc859c3d0 => 276
	i32 3362336904, ; 631: Xamarin.AndroidX.Activity.Ktx => 0xc8693088 => 208
	i32 3362522851, ; 632: Xamarin.AndroidX.Core => 0xc86c06e3 => 225
	i32 3366347497, ; 633: Java.Interop => 0xc8a662e9 => 168
	i32 3371992681, ; 634: Xamarin.Firebase.Encoders.Proto.dll => 0xc8fc8669 => 292
	i32 3374999561, ; 635: Xamarin.AndroidX.RecyclerView => 0xc92a6809 => 258
	i32 3381016424, ; 636: da\Microsoft.Maui.Controls.resources => 0xc9863768 => 353
	i32 3383578424, ; 637: Xamarin.Firebase.Encoders.JSON => 0xc9ad4f38 => 291
	i32 3395150330, ; 638: System.Runtime.CompilerServices.Unsafe.dll => 0xca5de1fa => 101
	i32 3403906625, ; 639: System.Security.Cryptography.OpenSsl.dll => 0xcae37e41 => 123
	i32 3405233483, ; 640: Xamarin.AndroidX.CustomView.PoolingContainer => 0xcaf7bd4b => 229
	i32 3428513518, ; 641: Microsoft.Extensions.DependencyInjection.dll => 0xcc5af6ee => 176
	i32 3429136800, ; 642: System.Xml => 0xcc6479a0 => 163
	i32 3430777524, ; 643: netstandard => 0xcc7d82b4 => 167
	i32 3437748879, ; 644: Xamarin.Firebase.Storage => 0xcce7e28f => 302
	i32 3441283291, ; 645: Xamarin.AndroidX.DynamicAnimation.dll => 0xcd1dd0db => 232
	i32 3445260447, ; 646: System.Formats.Tar => 0xcd5a809f => 39
	i32 3452344032, ; 647: Microsoft.Maui.Controls.Compatibility.dll => 0xcdc696e0 => 183
	i32 3463511458, ; 648: hr/Microsoft.Maui.Controls.resources.dll => 0xce70fda2 => 361
	i32 3471940407, ; 649: System.ComponentModel.TypeConverter.dll => 0xcef19b37 => 17
	i32 3473879593, ; 650: Xamarin.Grpc.OkHttp.dll => 0xcf0f3229 => 335
	i32 3476120550, ; 651: Mono.Android => 0xcf3163e6 => 171
	i32 3479583265, ; 652: ru/Microsoft.Maui.Controls.resources.dll => 0xcf663a21 => 374
	i32 3480803288, ; 653: Xamarin.GooglePlayServices.Measurement.dll => 0xcf78d7d8 => 323
	i32 3484440000, ; 654: ro\Microsoft.Maui.Controls.resources => 0xcfb055c0 => 373
	i32 3485117614, ; 655: System.Text.Json.dll => 0xcfbaacae => 137
	i32 3486566296, ; 656: System.Transactions => 0xcfd0c798 => 150
	i32 3493954962, ; 657: Xamarin.AndroidX.Concurrent.Futures.dll => 0xd0418592 => 221
	i32 3509114376, ; 658: System.Xml.Linq => 0xd128d608 => 155
	i32 3515174580, ; 659: System.Security.dll => 0xd1854eb4 => 130
	i32 3530912306, ; 660: System.Configuration => 0xd2757232 => 19
	i32 3539954161, ; 661: System.Net.HttpListener => 0xd2ff69f1 => 65
	i32 3560100363, ; 662: System.Threading.Timer => 0xd432d20b => 147
	i32 3570554715, ; 663: System.IO.FileSystem.AccessControl => 0xd4d2575b => 47
	i32 3580758918, ; 664: zh-HK\Microsoft.Maui.Controls.resources => 0xd56e0b86 => 381
	i32 3597029428, ; 665: Xamarin.Android.Glide.GifDecoder.dll => 0xd6665034 => 206
	i32 3597794883, ; 666: Xamarin.Firebase.Firestore => 0xd671fe43 => 293
	i32 3598340787, ; 667: System.Net.WebSockets.Client => 0xd67a52b3 => 79
	i32 3608519521, ; 668: System.Linq.dll => 0xd715a361 => 61
	i32 3624195450, ; 669: System.Runtime.InteropServices.RuntimeInformation => 0xd804d57a => 106
	i32 3627220390, ; 670: Xamarin.AndroidX.Print.dll => 0xd832fda6 => 256
	i32 3633644679, ; 671: Xamarin.AndroidX.Annotation.Experimental => 0xd8950487 => 210
	i32 3638274909, ; 672: System.IO.FileSystem.Primitives.dll => 0xd8dbab5d => 49
	i32 3641597786, ; 673: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0xd90e5f5a => 242
	i32 3643446276, ; 674: tr\Microsoft.Maui.Controls.resources => 0xd92a9404 => 378
	i32 3643854240, ; 675: Xamarin.AndroidX.Navigation.Fragment => 0xd930cda0 => 253
	i32 3645089577, ; 676: System.ComponentModel.DataAnnotations => 0xd943a729 => 14
	i32 3657292374, ; 677: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd9fdda56 => 175
	i32 3660523487, ; 678: System.Net.NetworkInformation => 0xda2f27df => 68
	i32 3666791084, ; 679: Plugin.Firebase.Crashlytics.dll => 0xda8ecaac => 194
	i32 3672681054, ; 680: Mono.Android.dll => 0xdae8aa5e => 171
	i32 3676670898, ; 681: Microsoft.Maui.Controls.HotReload.Forms => 0xdb258bb2 => 384
	i32 3682565725, ; 682: Xamarin.AndroidX.Browser => 0xdb7f7e5d => 216
	i32 3684561358, ; 683: Xamarin.AndroidX.Concurrent.Futures => 0xdb9df1ce => 221
	i32 3697841164, ; 684: zh-Hant/Microsoft.Maui.Controls.resources.dll => 0xdc68940c => 383
	i32 3700866549, ; 685: System.Net.WebProxy.dll => 0xdc96bdf5 => 78
	i32 3706696989, ; 686: Xamarin.AndroidX.Core.Core.Ktx.dll => 0xdcefb51d => 226
	i32 3716563718, ; 687: System.Runtime.Intrinsics => 0xdd864306 => 108
	i32 3718780102, ; 688: Xamarin.AndroidX.Annotation => 0xdda814c6 => 209
	i32 3724971120, ; 689: Xamarin.AndroidX.Navigation.Common.dll => 0xde068c70 => 252
	i32 3732100267, ; 690: System.Net.NameResolution => 0xde7354ab => 67
	i32 3735869466, ; 691: Plugin.Firebase.Analytics => 0xdeacd81a => 190
	i32 3737834244, ; 692: System.Net.Http.Json.dll => 0xdecad304 => 63
	i32 3748608112, ; 693: System.Diagnostics.DiagnosticSource => 0xdf6f3870 => 27
	i32 3751444290, ; 694: System.Xml.XPath => 0xdf9a7f42 => 160
	i32 3786282454, ; 695: Xamarin.AndroidX.Collection => 0xe1ae15d6 => 218
	i32 3792276235, ; 696: System.Collections.NonGeneric => 0xe2098b0b => 10
	i32 3800979733, ; 697: Microsoft.Maui.Controls.Compatibility => 0xe28e5915 => 183
	i32 3802395368, ; 698: System.Collections.Specialized.dll => 0xe2a3f2e8 => 11
	i32 3819260425, ; 699: System.Net.WebProxy => 0xe3a54a09 => 78
	i32 3823082795, ; 700: System.Security.Cryptography.dll => 0xe3df9d2b => 126
	i32 3829621856, ; 701: System.Numerics.dll => 0xe4436460 => 83
	i32 3841636137, ; 702: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xe4fab729 => 177
	i32 3844307129, ; 703: System.Net.Mail.dll => 0xe52378b9 => 66
	i32 3849253459, ; 704: System.Runtime.InteropServices.dll => 0xe56ef253 => 107
	i32 3870376305, ; 705: System.Net.HttpListener.dll => 0xe6b14171 => 65
	i32 3873536506, ; 706: System.Security.Principal => 0xe6e179fa => 128
	i32 3875112723, ; 707: System.Security.Cryptography.Encoding.dll => 0xe6f98713 => 122
	i32 3885497537, ; 708: System.Net.WebHeaderCollection.dll => 0xe797fcc1 => 77
	i32 3885922214, ; 709: Xamarin.AndroidX.Transition.dll => 0xe79e77a6 => 267
	i32 3888767677, ; 710: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller => 0xe7c9e2bd => 257
	i32 3889960447, ; 711: zh-Hans/Microsoft.Maui.Controls.resources.dll => 0xe7dc15ff => 382
	i32 3896106733, ; 712: System.Collections.Concurrent.dll => 0xe839deed => 8
	i32 3896760992, ; 713: Xamarin.AndroidX.Core.dll => 0xe843daa0 => 225
	i32 3901907137, ; 714: Microsoft.VisualBasic.Core.dll => 0xe89260c1 => 2
	i32 3910130544, ; 715: Xamarin.AndroidX.Collection.Jvm => 0xe90fdb70 => 219
	i32 3917891318, ; 716: Xamarin.Firebase.Storage.Common => 0xe98646f6 => 303
	i32 3920810846, ; 717: System.IO.Compression.FileSystem.dll => 0xe9b2d35e => 44
	i32 3921031405, ; 718: Xamarin.AndroidX.VersionedParcelable.dll => 0xe9b630ed => 270
	i32 3928044579, ; 719: System.Xml.ReaderWriter => 0xea213423 => 156
	i32 3930554604, ; 720: System.Security.Principal.dll => 0xea4780ec => 128
	i32 3931092270, ; 721: Xamarin.AndroidX.Navigation.UI => 0xea4fb52e => 255
	i32 3934056515, ; 722: Xamarin.JavaX.Inject.dll => 0xea7cf043 => 340
	i32 3943739589, ; 723: Xamarin.Grpc.Context.dll => 0xeb10b0c5 => 333
	i32 3945713374, ; 724: System.Data.DataSetExtensions.dll => 0xeb2ecede => 23
	i32 3953953790, ; 725: System.Text.Encoding.CodePages => 0xebac8bfe => 133
	i32 3955647286, ; 726: Xamarin.AndroidX.AppCompat.dll => 0xebc66336 => 212
	i32 3959773229, ; 727: Xamarin.AndroidX.Lifecycle.Process => 0xec05582d => 244
	i32 3970018735, ; 728: Xamarin.GooglePlayServices.Tasks.dll => 0xeca1adaf => 330
	i32 3979528423, ; 729: Plugin.Firebase.CloudMessaging => 0xed32c8e7 => 192
	i32 3980434154, ; 730: th/Microsoft.Maui.Controls.resources.dll => 0xed409aea => 377
	i32 3987592930, ; 731: he/Microsoft.Maui.Controls.resources.dll => 0xedadd6e2 => 359
	i32 3995218081, ; 732: Xamarin.GooglePlayServices.Measurement.Sdk.dll => 0xee2230a1 => 327
	i32 4003436829, ; 733: System.Diagnostics.Process.dll => 0xee9f991d => 29
	i32 4005556595, ; 734: Plugin.Firebase.Crashlytics => 0xeebff173 => 194
	i32 4015948917, ; 735: Xamarin.AndroidX.Annotation.Jvm.dll => 0xef5e8475 => 211
	i32 4025784931, ; 736: System.Memory => 0xeff49a63 => 62
	i32 4046471985, ; 737: Microsoft.Maui.Controls.Xaml.dll => 0xf1304331 => 185
	i32 4054681211, ; 738: System.Reflection.Emit.ILGeneration => 0xf1ad867b => 90
	i32 4068434129, ; 739: System.Private.Xml.Linq.dll => 0xf27f60d1 => 87
	i32 4073602200, ; 740: System.Threading.dll => 0xf2ce3c98 => 148
	i32 4094352644, ; 741: Microsoft.Maui.Essentials.dll => 0xf40add04 => 187
	i32 4099507663, ; 742: System.Drawing.dll => 0xf45985cf => 36
	i32 4100113165, ; 743: System.Private.Uri => 0xf462c30d => 86
	i32 4101593132, ; 744: Xamarin.AndroidX.Emoji2 => 0xf479582c => 233
	i32 4102112229, ; 745: pt/Microsoft.Maui.Controls.resources.dll => 0xf48143e5 => 372
	i32 4125707920, ; 746: ms/Microsoft.Maui.Controls.resources.dll => 0xf5e94e90 => 367
	i32 4126470640, ; 747: Microsoft.Extensions.DependencyInjection => 0xf5f4f1f0 => 176
	i32 4127667938, ; 748: System.IO.FileSystem.Watcher => 0xf60736e2 => 50
	i32 4130442656, ; 749: System.AppContext => 0xf6318da0 => 6
	i32 4147896353, ; 750: System.Reflection.Emit.ILGeneration.dll => 0xf73be021 => 90
	i32 4150914736, ; 751: uk\Microsoft.Maui.Controls.resources => 0xf769eeb0 => 379
	i32 4151237749, ; 752: System.Core => 0xf76edc75 => 21
	i32 4157403133, ; 753: Xamarin.Firebase.Common.Ktx.dll => 0xf7cceffd => 283
	i32 4159265925, ; 754: System.Xml.XmlSerializer => 0xf7e95c85 => 162
	i32 4161255271, ; 755: System.Reflection.TypeExtensions => 0xf807b767 => 96
	i32 4164802419, ; 756: System.IO.FileSystem.Watcher.dll => 0xf83dd773 => 50
	i32 4181436372, ; 757: System.Runtime.Serialization.Primitives => 0xf93ba7d4 => 113
	i32 4182413190, ; 758: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0xf94a8f86 => 249
	i32 4182880526, ; 759: Microsoft.VisualStudio.DesignTools.MobileTapContracts => 0xf951b10e => 385
	i32 4185676441, ; 760: System.Security => 0xf97c5a99 => 130
	i32 4192648326, ; 761: Xamarin.Firebase.Encoders.JSON.dll => 0xf9e6bc86 => 291
	i32 4196529839, ; 762: System.Net.WebClient.dll => 0xfa21f6af => 76
	i32 4213026141, ; 763: System.Diagnostics.DiagnosticSource.dll => 0xfb1dad5d => 27
	i32 4223148364, ; 764: Xamarin.Grpc.Android.dll => 0xfbb8214c => 331
	i32 4238158203, ; 765: Xamarin.GooglePlayServices.Measurement.Api => 0xfc9d297b => 324
	i32 4242216077, ; 766: Xamarin.Firebase.Dynamic.Links.dll => 0xfcdb148d => 289
	i32 4256097574, ; 767: Xamarin.AndroidX.Core.Core.Ktx => 0xfdaee526 => 226
	i32 4258378803, ; 768: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx => 0xfdd1b433 => 248
	i32 4260525087, ; 769: System.Buffers => 0xfdf2741f => 7
	i32 4269159614, ; 770: Xamarin.Firebase.Datatransport => 0xfe7634be => 288
	i32 4271975918, ; 771: Microsoft.Maui.Controls.dll => 0xfea12dee => 184
	i32 4274976490, ; 772: System.Runtime.Numerics => 0xfecef6ea => 110
	i32 4284549794, ; 773: Xamarin.Firebase.Components => 0xff610aa2 => 284
	i32 4292120959, ; 774: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xffd4917f => 249
	i32 4294763496 ; 775: Xamarin.AndroidX.ExifInterface.dll => 0xfffce3e8 => 235
], align 4

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [776 x i32] [
	i32 68, ; 0
	i32 336, ; 1
	i32 331, ; 2
	i32 67, ; 3
	i32 108, ; 4
	i32 245, ; 5
	i32 316, ; 6
	i32 48, ; 7
	i32 294, ; 8
	i32 80, ; 9
	i32 145, ; 10
	i32 348, ; 11
	i32 30, ; 12
	i32 383, ; 13
	i32 124, ; 14
	i32 188, ; 15
	i32 102, ; 16
	i32 318, ; 17
	i32 295, ; 18
	i32 263, ; 19
	i32 278, ; 20
	i32 107, ; 21
	i32 263, ; 22
	i32 139, ; 23
	i32 276, ; 24
	i32 343, ; 25
	i32 77, ; 26
	i32 193, ; 27
	i32 124, ; 28
	i32 13, ; 29
	i32 218, ; 30
	i32 132, ; 31
	i32 265, ; 32
	i32 151, ; 33
	i32 380, ; 34
	i32 381, ; 35
	i32 18, ; 36
	i32 216, ; 37
	i32 26, ; 38
	i32 317, ; 39
	i32 239, ; 40
	i32 1, ; 41
	i32 59, ; 42
	i32 42, ; 43
	i32 91, ; 44
	i32 222, ; 45
	i32 315, ; 46
	i32 335, ; 47
	i32 147, ; 48
	i32 241, ; 49
	i32 238, ; 50
	i32 352, ; 51
	i32 54, ; 52
	i32 319, ; 53
	i32 69, ; 54
	i32 380, ; 55
	i32 207, ; 56
	i32 83, ; 57
	i32 199, ; 58
	i32 365, ; 59
	i32 240, ; 60
	i32 364, ; 61
	i32 131, ; 62
	i32 55, ; 63
	i32 149, ; 64
	i32 277, ; 65
	i32 74, ; 66
	i32 145, ; 67
	i32 62, ; 68
	i32 146, ; 69
	i32 387, ; 70
	i32 165, ; 71
	i32 196, ; 72
	i32 376, ; 73
	i32 223, ; 74
	i32 12, ; 75
	i32 309, ; 76
	i32 236, ; 77
	i32 125, ; 78
	i32 287, ; 79
	i32 152, ; 80
	i32 113, ; 81
	i32 166, ; 82
	i32 164, ; 83
	i32 238, ; 84
	i32 306, ; 85
	i32 251, ; 86
	i32 279, ; 87
	i32 306, ; 88
	i32 84, ; 89
	i32 363, ; 90
	i32 357, ; 91
	i32 304, ; 92
	i32 182, ; 93
	i32 150, ; 94
	i32 343, ; 95
	i32 60, ; 96
	i32 178, ; 97
	i32 51, ; 98
	i32 329, ; 99
	i32 103, ; 100
	i32 114, ; 101
	i32 40, ; 102
	i32 310, ; 103
	i32 274, ; 104
	i32 120, ; 105
	i32 319, ; 106
	i32 371, ; 107
	i32 52, ; 108
	i32 44, ; 109
	i32 119, ; 110
	i32 228, ; 111
	i32 369, ; 112
	i32 234, ; 113
	i32 81, ; 114
	i32 326, ; 115
	i32 136, ; 116
	i32 270, ; 117
	i32 214, ; 118
	i32 8, ; 119
	i32 73, ; 120
	i32 351, ; 121
	i32 155, ; 122
	i32 345, ; 123
	i32 154, ; 124
	i32 92, ; 125
	i32 341, ; 126
	i32 45, ; 127
	i32 366, ; 128
	i32 354, ; 129
	i32 332, ; 130
	i32 202, ; 131
	i32 344, ; 132
	i32 109, ; 133
	i32 129, ; 134
	i32 25, ; 135
	i32 204, ; 136
	i32 72, ; 137
	i32 55, ; 138
	i32 308, ; 139
	i32 46, ; 140
	i32 375, ; 141
	i32 181, ; 142
	i32 229, ; 143
	i32 22, ; 144
	i32 243, ; 145
	i32 86, ; 146
	i32 43, ; 147
	i32 160, ; 148
	i32 71, ; 149
	i32 256, ; 150
	i32 297, ; 151
	i32 192, ; 152
	i32 3, ; 153
	i32 42, ; 154
	i32 63, ; 155
	i32 298, ; 156
	i32 16, ; 157
	i32 53, ; 158
	i32 378, ; 159
	i32 316, ; 160
	i32 105, ; 161
	i32 344, ; 162
	i32 201, ; 163
	i32 193, ; 164
	i32 311, ; 165
	i32 240, ; 166
	i32 34, ; 167
	i32 158, ; 168
	i32 85, ; 169
	i32 32, ; 170
	i32 12, ; 171
	i32 51, ; 172
	i32 305, ; 173
	i32 196, ; 174
	i32 56, ; 175
	i32 260, ; 176
	i32 36, ; 177
	i32 177, ; 178
	i32 353, ; 179
	i32 313, ; 180
	i32 212, ; 181
	i32 322, ; 182
	i32 35, ; 183
	i32 197, ; 184
	i32 58, ; 185
	i32 247, ; 186
	i32 173, ; 187
	i32 17, ; 188
	i32 338, ; 189
	i32 342, ; 190
	i32 0, ; 191
	i32 164, ; 192
	i32 280, ; 193
	i32 275, ; 194
	i32 366, ; 195
	i32 246, ; 196
	i32 180, ; 197
	i32 299, ; 198
	i32 273, ; 199
	i32 337, ; 200
	i32 372, ; 201
	i32 153, ; 202
	i32 269, ; 203
	i32 254, ; 204
	i32 370, ; 205
	i32 214, ; 206
	i32 29, ; 207
	i32 52, ; 208
	i32 200, ; 209
	i32 337, ; 210
	i32 368, ; 211
	i32 274, ; 212
	i32 219, ; 213
	i32 5, ; 214
	i32 326, ; 215
	i32 352, ; 216
	i32 314, ; 217
	i32 264, ; 218
	i32 346, ; 219
	i32 268, ; 220
	i32 198, ; 221
	i32 220, ; 222
	i32 345, ; 223
	i32 211, ; 224
	i32 231, ; 225
	i32 85, ; 226
	i32 339, ; 227
	i32 273, ; 228
	i32 61, ; 229
	i32 282, ; 230
	i32 112, ; 231
	i32 57, ; 232
	i32 382, ; 233
	i32 260, ; 234
	i32 325, ; 235
	i32 99, ; 236
	i32 340, ; 237
	i32 19, ; 238
	i32 224, ; 239
	i32 315, ; 240
	i32 111, ; 241
	i32 101, ; 242
	i32 281, ; 243
	i32 102, ; 244
	i32 350, ; 245
	i32 104, ; 246
	i32 311, ; 247
	i32 0, ; 248
	i32 71, ; 249
	i32 38, ; 250
	i32 32, ; 251
	i32 103, ; 252
	i32 73, ; 253
	i32 356, ; 254
	i32 9, ; 255
	i32 123, ; 256
	i32 46, ; 257
	i32 213, ; 258
	i32 182, ; 259
	i32 9, ; 260
	i32 43, ; 261
	i32 4, ; 262
	i32 261, ; 263
	i32 360, ; 264
	i32 355, ; 265
	i32 285, ; 266
	i32 296, ; 267
	i32 31, ; 268
	i32 138, ; 269
	i32 92, ; 270
	i32 332, ; 271
	i32 93, ; 272
	i32 375, ; 273
	i32 49, ; 274
	i32 141, ; 275
	i32 112, ; 276
	i32 140, ; 277
	i32 230, ; 278
	i32 115, ; 279
	i32 313, ; 280
	i32 157, ; 281
	i32 384, ; 282
	i32 76, ; 283
	i32 79, ; 284
	i32 250, ; 285
	i32 37, ; 286
	i32 272, ; 287
	i32 234, ; 288
	i32 227, ; 289
	i32 64, ; 290
	i32 138, ; 291
	i32 15, ; 292
	i32 303, ; 293
	i32 116, ; 294
	i32 266, ; 295
	i32 307, ; 296
	i32 287, ; 297
	i32 222, ; 298
	i32 48, ; 299
	i32 70, ; 300
	i32 80, ; 301
	i32 126, ; 302
	i32 94, ; 303
	i32 121, ; 304
	i32 26, ; 305
	i32 195, ; 306
	i32 243, ; 307
	i32 97, ; 308
	i32 28, ; 309
	i32 217, ; 310
	i32 373, ; 311
	i32 351, ; 312
	i32 149, ; 313
	i32 169, ; 314
	i32 317, ; 315
	i32 4, ; 316
	i32 98, ; 317
	i32 33, ; 318
	i32 93, ; 319
	i32 265, ; 320
	i32 178, ; 321
	i32 21, ; 322
	i32 41, ; 323
	i32 170, ; 324
	i32 367, ; 325
	i32 236, ; 326
	i32 359, ; 327
	i32 250, ; 328
	i32 342, ; 329
	i32 307, ; 330
	i32 255, ; 331
	i32 2, ; 332
	i32 134, ; 333
	i32 111, ; 334
	i32 386, ; 335
	i32 179, ; 336
	i32 379, ; 337
	i32 204, ; 338
	i32 376, ; 339
	i32 58, ; 340
	i32 95, ; 341
	i32 281, ; 342
	i32 358, ; 343
	i32 292, ; 344
	i32 39, ; 345
	i32 215, ; 346
	i32 386, ; 347
	i32 25, ; 348
	i32 94, ; 349
	i32 89, ; 350
	i32 99, ; 351
	i32 321, ; 352
	i32 10, ; 353
	i32 300, ; 354
	i32 87, ; 355
	i32 191, ; 356
	i32 195, ; 357
	i32 100, ; 358
	i32 262, ; 359
	i32 174, ; 360
	i32 206, ; 361
	i32 355, ; 362
	i32 7, ; 363
	i32 247, ; 364
	i32 350, ; 365
	i32 203, ; 366
	i32 88, ; 367
	i32 277, ; 368
	i32 242, ; 369
	i32 154, ; 370
	i32 354, ; 371
	i32 33, ; 372
	i32 116, ; 373
	i32 301, ; 374
	i32 308, ; 375
	i32 82, ; 376
	i32 189, ; 377
	i32 318, ; 378
	i32 305, ; 379
	i32 20, ; 380
	i32 320, ; 381
	i32 11, ; 382
	i32 162, ; 383
	i32 3, ; 384
	i32 186, ; 385
	i32 362, ; 386
	i32 278, ; 387
	i32 181, ; 388
	i32 324, ; 389
	i32 179, ; 390
	i32 84, ; 391
	i32 333, ; 392
	i32 347, ; 393
	i32 64, ; 394
	i32 364, ; 395
	i32 199, ; 396
	i32 269, ; 397
	i32 143, ; 398
	i32 283, ; 399
	i32 294, ; 400
	i32 251, ; 401
	i32 157, ; 402
	i32 41, ; 403
	i32 117, ; 404
	i32 175, ; 405
	i32 205, ; 406
	i32 358, ; 407
	i32 258, ; 408
	i32 131, ; 409
	i32 75, ; 410
	i32 66, ; 411
	i32 368, ; 412
	i32 302, ; 413
	i32 172, ; 414
	i32 209, ; 415
	i32 143, ; 416
	i32 106, ; 417
	i32 151, ; 418
	i32 70, ; 419
	i32 327, ; 420
	i32 156, ; 421
	i32 174, ; 422
	i32 121, ; 423
	i32 280, ; 424
	i32 127, ; 425
	i32 363, ; 426
	i32 152, ; 427
	i32 233, ; 428
	i32 385, ; 429
	i32 141, ; 430
	i32 220, ; 431
	i32 360, ; 432
	i32 20, ; 433
	i32 14, ; 434
	i32 286, ; 435
	i32 135, ; 436
	i32 75, ; 437
	i32 59, ; 438
	i32 223, ; 439
	i32 167, ; 440
	i32 168, ; 441
	i32 184, ; 442
	i32 299, ; 443
	i32 300, ; 444
	i32 15, ; 445
	i32 74, ; 446
	i32 322, ; 447
	i32 6, ; 448
	i32 23, ; 449
	i32 245, ; 450
	i32 203, ; 451
	i32 286, ; 452
	i32 328, ; 453
	i32 91, ; 454
	i32 361, ; 455
	i32 309, ; 456
	i32 1, ; 457
	i32 136, ; 458
	i32 246, ; 459
	i32 268, ; 460
	i32 134, ; 461
	i32 69, ; 462
	i32 146, ; 463
	i32 334, ; 464
	i32 370, ; 465
	i32 312, ; 466
	i32 347, ; 467
	i32 237, ; 468
	i32 180, ; 469
	i32 88, ; 470
	i32 96, ; 471
	i32 290, ; 472
	i32 227, ; 473
	i32 191, ; 474
	i32 298, ; 475
	i32 232, ; 476
	i32 365, ; 477
	i32 31, ; 478
	i32 45, ; 479
	i32 241, ; 480
	i32 290, ; 481
	i32 336, ; 482
	i32 275, ; 483
	i32 205, ; 484
	i32 109, ; 485
	i32 158, ; 486
	i32 35, ; 487
	i32 346, ; 488
	i32 22, ; 489
	i32 114, ; 490
	i32 57, ; 491
	i32 266, ; 492
	i32 144, ; 493
	i32 301, ; 494
	i32 118, ; 495
	i32 120, ; 496
	i32 110, ; 497
	i32 207, ; 498
	i32 139, ; 499
	i32 213, ; 500
	i32 54, ; 501
	i32 105, ; 502
	i32 293, ; 503
	i32 371, ; 504
	i32 185, ; 505
	i32 189, ; 506
	i32 190, ; 507
	i32 186, ; 508
	i32 339, ; 509
	i32 133, ; 510
	i32 289, ; 511
	i32 341, ; 512
	i32 312, ; 513
	i32 271, ; 514
	i32 259, ; 515
	i32 377, ; 516
	i32 237, ; 517
	i32 325, ; 518
	i32 349, ; 519
	i32 188, ; 520
	i32 159, ; 521
	i32 284, ; 522
	i32 356, ; 523
	i32 224, ; 524
	i32 163, ; 525
	i32 132, ; 526
	i32 259, ; 527
	i32 161, ; 528
	i32 369, ; 529
	i32 248, ; 530
	i32 320, ; 531
	i32 140, ; 532
	i32 271, ; 533
	i32 267, ; 534
	i32 334, ; 535
	i32 169, ; 536
	i32 187, ; 537
	i32 208, ; 538
	i32 279, ; 539
	i32 295, ; 540
	i32 310, ; 541
	i32 40, ; 542
	i32 297, ; 543
	i32 235, ; 544
	i32 81, ; 545
	i32 56, ; 546
	i32 37, ; 547
	i32 97, ; 548
	i32 166, ; 549
	i32 172, ; 550
	i32 296, ; 551
	i32 272, ; 552
	i32 82, ; 553
	i32 210, ; 554
	i32 338, ; 555
	i32 98, ; 556
	i32 30, ; 557
	i32 159, ; 558
	i32 201, ; 559
	i32 18, ; 560
	i32 314, ; 561
	i32 127, ; 562
	i32 119, ; 563
	i32 231, ; 564
	i32 262, ; 565
	i32 244, ; 566
	i32 198, ; 567
	i32 264, ; 568
	i32 165, ; 569
	i32 239, ; 570
	i32 387, ; 571
	i32 323, ; 572
	i32 261, ; 573
	i32 252, ; 574
	i32 330, ; 575
	i32 170, ; 576
	i32 16, ; 577
	i32 282, ; 578
	i32 144, ; 579
	i32 362, ; 580
	i32 125, ; 581
	i32 285, ; 582
	i32 118, ; 583
	i32 38, ; 584
	i32 288, ; 585
	i32 115, ; 586
	i32 328, ; 587
	i32 47, ; 588
	i32 142, ; 589
	i32 117, ; 590
	i32 34, ; 591
	i32 173, ; 592
	i32 348, ; 593
	i32 304, ; 594
	i32 95, ; 595
	i32 53, ; 596
	i32 253, ; 597
	i32 129, ; 598
	i32 153, ; 599
	i32 24, ; 600
	i32 161, ; 601
	i32 230, ; 602
	i32 200, ; 603
	i32 148, ; 604
	i32 349, ; 605
	i32 104, ; 606
	i32 202, ; 607
	i32 321, ; 608
	i32 89, ; 609
	i32 217, ; 610
	i32 60, ; 611
	i32 142, ; 612
	i32 100, ; 613
	i32 5, ; 614
	i32 13, ; 615
	i32 197, ; 616
	i32 122, ; 617
	i32 135, ; 618
	i32 28, ; 619
	i32 357, ; 620
	i32 72, ; 621
	i32 228, ; 622
	i32 24, ; 623
	i32 329, ; 624
	i32 215, ; 625
	i32 257, ; 626
	i32 254, ; 627
	i32 374, ; 628
	i32 137, ; 629
	i32 276, ; 630
	i32 208, ; 631
	i32 225, ; 632
	i32 168, ; 633
	i32 292, ; 634
	i32 258, ; 635
	i32 353, ; 636
	i32 291, ; 637
	i32 101, ; 638
	i32 123, ; 639
	i32 229, ; 640
	i32 176, ; 641
	i32 163, ; 642
	i32 167, ; 643
	i32 302, ; 644
	i32 232, ; 645
	i32 39, ; 646
	i32 183, ; 647
	i32 361, ; 648
	i32 17, ; 649
	i32 335, ; 650
	i32 171, ; 651
	i32 374, ; 652
	i32 323, ; 653
	i32 373, ; 654
	i32 137, ; 655
	i32 150, ; 656
	i32 221, ; 657
	i32 155, ; 658
	i32 130, ; 659
	i32 19, ; 660
	i32 65, ; 661
	i32 147, ; 662
	i32 47, ; 663
	i32 381, ; 664
	i32 206, ; 665
	i32 293, ; 666
	i32 79, ; 667
	i32 61, ; 668
	i32 106, ; 669
	i32 256, ; 670
	i32 210, ; 671
	i32 49, ; 672
	i32 242, ; 673
	i32 378, ; 674
	i32 253, ; 675
	i32 14, ; 676
	i32 175, ; 677
	i32 68, ; 678
	i32 194, ; 679
	i32 171, ; 680
	i32 384, ; 681
	i32 216, ; 682
	i32 221, ; 683
	i32 383, ; 684
	i32 78, ; 685
	i32 226, ; 686
	i32 108, ; 687
	i32 209, ; 688
	i32 252, ; 689
	i32 67, ; 690
	i32 190, ; 691
	i32 63, ; 692
	i32 27, ; 693
	i32 160, ; 694
	i32 218, ; 695
	i32 10, ; 696
	i32 183, ; 697
	i32 11, ; 698
	i32 78, ; 699
	i32 126, ; 700
	i32 83, ; 701
	i32 177, ; 702
	i32 66, ; 703
	i32 107, ; 704
	i32 65, ; 705
	i32 128, ; 706
	i32 122, ; 707
	i32 77, ; 708
	i32 267, ; 709
	i32 257, ; 710
	i32 382, ; 711
	i32 8, ; 712
	i32 225, ; 713
	i32 2, ; 714
	i32 219, ; 715
	i32 303, ; 716
	i32 44, ; 717
	i32 270, ; 718
	i32 156, ; 719
	i32 128, ; 720
	i32 255, ; 721
	i32 340, ; 722
	i32 333, ; 723
	i32 23, ; 724
	i32 133, ; 725
	i32 212, ; 726
	i32 244, ; 727
	i32 330, ; 728
	i32 192, ; 729
	i32 377, ; 730
	i32 359, ; 731
	i32 327, ; 732
	i32 29, ; 733
	i32 194, ; 734
	i32 211, ; 735
	i32 62, ; 736
	i32 185, ; 737
	i32 90, ; 738
	i32 87, ; 739
	i32 148, ; 740
	i32 187, ; 741
	i32 36, ; 742
	i32 86, ; 743
	i32 233, ; 744
	i32 372, ; 745
	i32 367, ; 746
	i32 176, ; 747
	i32 50, ; 748
	i32 6, ; 749
	i32 90, ; 750
	i32 379, ; 751
	i32 21, ; 752
	i32 283, ; 753
	i32 162, ; 754
	i32 96, ; 755
	i32 50, ; 756
	i32 113, ; 757
	i32 249, ; 758
	i32 385, ; 759
	i32 130, ; 760
	i32 291, ; 761
	i32 76, ; 762
	i32 27, ; 763
	i32 331, ; 764
	i32 324, ; 765
	i32 289, ; 766
	i32 226, ; 767
	i32 248, ; 768
	i32 7, ; 769
	i32 288, ; 770
	i32 184, ; 771
	i32 110, ; 772
	i32 284, ; 773
	i32 249, ; 774
	i32 235 ; 775
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 4

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 4

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 4

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 4, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

; Metadata
!llvm.module.flags = !{!0, !1, !7}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ a8cd27e430e55df3e3c1e3a43d35c11d9512a2db"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"min_enum_size", i32 4}
