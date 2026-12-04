Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72846606A31F
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RAr6h1XB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12D3A10E507;
	Mon,  7 Dec 2026 10:58:22 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012016.outbound.protection.outlook.com [52.101.48.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F412210E662
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 10:10:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jnLwuWGAyzgxxoaUR/N5zzWEvZsM2lC4MBcVg8bUIVu1UwXg62RxiaQ55+Sf1n8pXeJfbr9OVQWqg7YFlFENGqxqfrCwDVfksMqHRxk3ImcVPfHXMzIHYZgutWnHAFSkWcAYVqDP1RIEKFcWGaoyidaqToc6ShD4lY0VR7TC6OR0hQMHmUb1CIdi94hPyBYnxBTx+qkcDhsx/OMvb9r7ovWRkDY6GSMi7vQDqd/R8bGpJEQEP2LOS7eHFkwORZ5LrbqCk1CRS4xltfC480wylAql8xLUDHV4aukBC9k2ZI3gmodC6b+dIDyCHJc7vdsGgMRAwGlNCSMPKV1FMuvMaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bEX1O1UQvrMa9uJdRSYtQP8G7/fjwPbgauT1FKx+ZT0=;
 b=ZfYiDRcuBtjjjcDX+WBx+A9JrRXT414rHQPGlvYqLLGwrqyXDuPTAxWUMArVjuJNayrGUQVBRftxkpBQzaAefH9kMVjaA1hNZ4VZ5lzocRAXJXsy0l9rB/yT59xlDiaLnz51N1cxGluO0rRUXQpSB/TJr33v14txoaWi8Mv1lt+z/E365L0ttaXfMxPSZIccSsCl6VllFuxPA5wQ2E1oHu6E7v18IoORa8fleHA67BY+dWz3m1x4Gt39MIUuL3wDezsCB9TnKQrBvd17buUtqzSdM0vJXFDoEQH2K3Erzh4fjG3RcIH0RvBZajtq3xt3szEKdktpLNGAQJGYDS6Nbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bEX1O1UQvrMa9uJdRSYtQP8G7/fjwPbgauT1FKx+ZT0=;
 b=RAr6h1XBlBnYwOQ8bAZlMDOj73LCfSSLLl8aa9rIP5AfFcsablrPafyJq7HmuUWP6KtwMZJdFqe1CmjtmVuZ0eQtbX4tikI0jl5y/VVIBAR3XmRYjUCPUwqMq26pFYw3vTmiV34U7ifT/7FnSXc+yhnPP1RRsxY5GDrsoZl5tpk=
Received: from BY5PR12MB4228.namprd12.prod.outlook.com (2603:10b6:a03:20b::22)
 by IA1PR12MB7759.namprd12.prod.outlook.com (2603:10b6:208:420::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:10:10 +0000
Received: from BY5PR12MB4228.namprd12.prod.outlook.com
 ([fe80::c848:503:6a34:6ee]) by BY5PR12MB4228.namprd12.prod.outlook.com
 ([fe80::c848:503:6a34:6ee%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:10:10 +0000
From: "Li, Yuling" <Yuling.Li@amd.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>,
 "jani.nikula@intel.com" <jani.nikula@intel.com>
CC: "Prosyak, Vitaly" <Vitaly.Prosyak@amd.com>
Subject: Re: [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test with
 multiple overlays
Thread-Topic: [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test
 with multiple overlays
Thread-Index: AQHdeMEsqPviA5WWwEegbbrIZo8XYLdMvRmh
Date: Fri, 4 Dec 2026 10:10:10 +0000
Message-ID: <BY5PR12MB42281469E60FB530A7B986CAF64A2@BY5PR12MB4228.namprd12.prod.outlook.com>
References: <20261120073049.91138-1-Yuling.Li@amd.com>
In-Reply-To: <20261120073049.91138-1-Yuling.Li@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: jani.nikula@intel.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-04T10:10:10.165Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY5PR12MB4228:EE_|IA1PR12MB7759:EE_
x-ms-office365-filtering-correlation-id: e3b0ed6f-b167-46f9-1394-08df51eec7ce
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|18002099003|22082099003|3023799007|8096899003|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022115727099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003;
x-microsoft-antispam-message-info: VXRJisxxPTmvpnXJx6cNH9rOPleHddXyLDXE40MjYdhr+oISTY3O6wMG5I0324mnE26ARk8Ew9fyXy29ZmTOMZdrk3+NWUJw2/XHPSLzycnFmcMXo43LDm2W3Eqa8RksmNSbYe6BNGoNLSMEYpyzxYAu+hdYzt93OYNwG87NgpcdAe+n+XgIBvp6b5fZeGkHvH+jwQ41DqgXsTHFD7IH5HneIYBC6XS2j4DwypFVl5LWO+9oFhLH2S1hK2oCYhhVvkNxqxGe89ejtFubLG4vCK1R84FwNgb7eg7fpOAVmj2DmrMv7gqJskYBjT+zj5HFBPr5LKRqS0LZVrBIR1l84n0rEr7JEU29Q4Jp93sdzgHNBn7lvUmNR+QLlW6MiZp5nAvjDLDJwrbt64WO8IafPwna+Vha/UEKG8Gv+zll9lbSDPKREqwzXm496ZoskKmLyyGm1FUcq2t36mGksPR/SSLOEAPD7y8TkK1n6g0ciunAuXqtdgTxFZffvCh0dEC1UBDeJu0PWOrKqBgot0xNObPnLZ1zY/gEBN9mzXueH9VSLZxyk7i8H0qKHjTk5j+VUPAMGWgXfUPwmzwGbmnUnWLpbLfQTP9FP9hv6cGAXLQcILi5ydOl23tiBXIVBnnC+ksHDkpWCFkMv1TP5PvioH2MGVp5mE02z5MGX3A+0hpu1EgwvViR4K6+wfP6ovwSq49kx1zDt8atgNQYL03JBFvx0gc+fNV4h2N6nXUv7xc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR12MB4228.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(8096899003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022115727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?c4PGbib0kyuqLcB/u0h5HyG9UHcwOnUg9OFcQhHqWV7ZShYwV1r9565uWH?=
 =?iso-8859-1?Q?At8hzBKWAMVau0yg2uBVUQOSIGhyO9GXz5R7YoysguumJ0r1XjudeS6+E7?=
 =?iso-8859-1?Q?qtRwBYCy49gXOBZb9/pKCR08F4tPWLvwxwbfxai2RpUz6EsiPR5yewQ+nd?=
 =?iso-8859-1?Q?jn3MB10npDd54a2zYsxz63PPozkEm9PaDqUUn9wl05WelSeu+VOKyiVX5h?=
 =?iso-8859-1?Q?oPsTLPNtMUe5BrhTFXdBGjt3i1y2s+jlXZvC2OrN6+aA24So5pi8eB2OT1?=
 =?iso-8859-1?Q?utzC34YmgXond+FCBBj4OeSkBe3Y56KasgSLI+drSaDJ/LNqyN2sIGPvWM?=
 =?iso-8859-1?Q?cU/faAPxhW/6fDYWB+/pTmRhaR/BghPOr4KgOE65ja4tb8EzqGjxeTtKcl?=
 =?iso-8859-1?Q?hIa9r3SmaryM6YvXWHh8VS6J6xWR3jK32lm8PPULvUG0W0MdSDjpBHRx/B?=
 =?iso-8859-1?Q?OqwDWQlq6SQNSrSwNsgmDT2TADoxurweNIxtkpwtTTQYCfhvtVoJyuNNYV?=
 =?iso-8859-1?Q?Ev88QIE8dTEUYT/R6T2xd951I2zkf3gkTTpJlhRD+GKu/gScwDmJl55UeN?=
 =?iso-8859-1?Q?27uT5UnDUAvMadnGdPNAwOIS/Y2VE32V4D2mKqoIenHkXh4otuNAUumv34?=
 =?iso-8859-1?Q?Ocokkn5hUFjYnXtRwAIBZ+VVWS6HOlaB1t4rmegAsN/Mer3kAfFAlWUMOw?=
 =?iso-8859-1?Q?iyICuZQNHfqp1mKlpopfVn8UaFrRBdni4HS1yn2IhrTUy/FggUhU8pIJed?=
 =?iso-8859-1?Q?mgTHqlSexETLg2SlldZeULC+qycdgrPYfGaueZecOa/Upx288ocyLFOvpq?=
 =?iso-8859-1?Q?0Jc8TNsX31FRvGmISjGxBVw1EgVwk+/lDDbWUlOJIIrGaNSPnKvkF3mWU8?=
 =?iso-8859-1?Q?Corm+v60WKAPftMkf+egsz1HMurOShMMEMHUJJmMWNuerTqtoYIyPC7A0i?=
 =?iso-8859-1?Q?8dUJH/ZFLrb7dKVfbtKdAXhtVWe1bKouFF7ye9fcPo4u4ygLe4tOFVHEIH?=
 =?iso-8859-1?Q?uSHJOK3ERJgcVc2/je+rFN2YgM26drd+EPM1kb30CYtKx03QOGew46ztSX?=
 =?iso-8859-1?Q?IYVgG+T2nuWmT7HD9yXOPWrbTyUopV1Bl0B74pPXJN+YU4gH9OykgHcgeE?=
 =?iso-8859-1?Q?G3oOB/nMWlS/+acSLVDJTq60cCQsk2a174/tFMOnkoSwLKSLW3wNs3cODP?=
 =?iso-8859-1?Q?JasYpPHeFQAFltQxu7UiRt4UpwZcUkINIQc0U2UBkliaI2kuAPFJfi5+4B?=
 =?iso-8859-1?Q?ibKbWwkho4W4xDZ1x52Iw0KBwp4ox2CAMp6yS04Z/PNixQISBDTEDADDuX?=
 =?iso-8859-1?Q?CkNZ1lu7/hNGBeug80CKyaMZXZWHX0AYha52vL1wvBjK7YQEV31JLZbIr5?=
 =?iso-8859-1?Q?BzNI/QKzbikgNF7G3uUGlv3CBWNhxvcQtRj3yNysnu6A6vf+sVY+9j7N0o?=
 =?iso-8859-1?Q?Sm8HxTHKndePE+6CytDSpyzrOXShzKFt5l9oSejPREZ11fItwDs1KrSuZg?=
 =?iso-8859-1?Q?NC+1kcZy8/AjxzgC69wwhAGJ++uEtvojNFTq353pQ1IPdRIG2dB+hvYEvg?=
 =?iso-8859-1?Q?rv74mMSiCKJvPh/jISpqsW3651yHAxrxjYYXS+cdRx9Asou5sn8p7wC8L0?=
 =?iso-8859-1?Q?DnzcnB9Kx3eHI4GpJkebcjiGGjeh9cMjLm+5daDyHpW8JDHS6jeWn+BFMw?=
 =?iso-8859-1?Q?anpPHWNrU2YcXIMr3Ehj5wEWghIY9XnL+68nAvyEWdylaMm2FsB9m5Gdxg?=
 =?iso-8859-1?Q?TcttxtMOJUAcOpj8ISGjOEQEutEjxjDsG111tp+lEvxzL94UfvkCmk2L4l?=
 =?iso-8859-1?Q?qa/cU2lAeA=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_BY5PR12MB42281469E60FB530A7B986CAF64A2BY5PR12MB4228namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY5PR12MB4228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3b0ed6f-b167-46f9-1394-08df51eec7ce
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 10:10:10.5944 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: L8erF9NFy/ODgb1BoskuKgudHJcwC64jP7j64AXRZww+E0He4sC4aaoRt5dn8qLtpDuQIjvo8TO4z+3NOcPvmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7759
X-Mailman-Approved-At: Mon, 07 Dec 2026 10:57:20 +0000
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_BY5PR12MB42281469E60FB530A7B986CAF64A2BY5PR12MB4228namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

AMD General

Hi @jani.nikula@intel.com<mailto:jani.nikula@intel.com>,

Could you please review the AMD display / multi-overlay cursor coverage in =
this patch?

Best regards,
Yuling

________________________________
From: Li, Yuling <Yuling.Li@amd.com>
Sent: Friday, November 20, 2026 3:30 PM
To: igt-dev@lists.freedesktop.org <igt-dev@lists.freedesktop.org>
Cc: Prosyak, Vitaly <Vitaly.Prosyak@amd.com>; Li, Yuling <Yuling.Li@amd.com=
>
Subject: [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test with =
multiple overlays

Exercise native cursor visibility while three overlay planes are
switched between quadrant positions.

This reproduces incorrect cursor suppression when a split overlay
is mistaken for a split partner that covers the lower pipe.
The issue exposed by this test was fixed in Linux kernel.

Signed-off-by: Yuling Li <Yuling.Li@amd.com>
---
 tests/kms_plane_cursor.c | 233 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 228 insertions(+), 5 deletions(-)

diff --git a/tests/kms_plane_cursor.c b/tests/kms_plane_cursor.c
index 4b69f1a17..48e5a1c13 100644
--- a/tests/kms_plane_cursor.c
+++ b/tests/kms_plane_cursor.c
@@ -24,7 +24,7 @@
  * TEST: kms plane cursor
  * Category: Display
  * Description: Tests cursor interactions with primary and overlay planes.
- * Driver requirement: i915, xe
+ * Driver requirement: i915, xe, amdgpu
  * Mega feature: General Display Features
  */

@@ -37,6 +37,10 @@
  * SUBTEST: primary
  * Description: Tests atomic cursor positioning on primary plane
  *
+ * SUBTEST: multi-overlay
+ * Description: Tests native cursor positioning with three overlays arrang=
ed in
+ *              quadrants while switching their positions
+ *
  * SUBTEST: viewport
  * Description: Tests atomic cursor positioning on primary plane and overl=
ay plane
  *              with buffer larger than viewport used for display
@@ -47,13 +51,14 @@
  *
  * Some assumptions made:
  * - Cursor planes can be placed on top of overlay planes
- * - DRM index indicates z-ordering, higher index =3D higher z-order
+ * - Overlay z-order follows zpos, with plane ID used to break ties
  */

 enum {
         TEST_PRIMARY =3D 0,
         TEST_OVERLAY =3D 1 << 0,
         TEST_VIEWPORT =3D 1 << 1,
+       TEST_MPO =3D 1 << 2,
 };

 typedef struct {
@@ -73,6 +78,7 @@ typedef struct data {
         igt_display_t display;
         igt_plane_t *primary;
         igt_plane_t *overlay;
+       igt_plane_t *overlays[3];
         igt_plane_t *cursor;
         igt_output_t *output;
         igt_crtc_t *crtc;
@@ -81,6 +87,7 @@ typedef struct data {
         igt_fb_t ref_fb;
         igt_fb_t pfb;
         igt_fb_t ofb;
+       igt_fb_t mpo_fbs[3];
         igt_fb_t cfb;
         int drm_fd;
         rect_t rect;
@@ -88,6 +95,49 @@ typedef struct data {
         uint64_t max_curh;
 } data_t;

+enum quadrant {
+       TOP_LEFT,
+       TOP_RIGHT,
+       BOTTOM_LEFT,
+       BOTTOM_RIGHT,
+       QUADRANT_COUNT,
+};
+
+static const enum quadrant mpo_slots[3][3] =3D {
+       { TOP_RIGHT, BOTTOM_RIGHT, BOTTOM_LEFT },
+       { BOTTOM_RIGHT, BOTTOM_LEFT, TOP_RIGHT },
+       { BOTTOM_LEFT, TOP_RIGHT, BOTTOM_RIGHT },
+};
+
+static const double mpo_colors[3][3] =3D {
+       { 0.25, 0.25, 0.25 },
+       { 0.50, 0.50, 0.50 },
+       { 0.75, 0.75, 0.75 },
+};
+
+static int plane_zpos_cmp(const void *left, const void *right)
+{
+       igt_plane_t *plane_left =3D *(igt_plane_t * const *)left;
+       igt_plane_t *plane_right =3D *(igt_plane_t * const *)right;
+       uint64_t zpos_left =3D 0, zpos_right =3D 0;
+
+       if (igt_plane_has_prop(plane_left, IGT_PLANE_ZPOS) &&
+           igt_plane_has_prop(plane_right, IGT_PLANE_ZPOS)) {
+               zpos_left =3D igt_plane_get_prop(plane_left, IGT_PLANE_ZPOS=
);
+               zpos_right =3D igt_plane_get_prop(plane_right, IGT_PLANE_ZP=
OS);
+       }
+
+       if (zpos_left < zpos_right)
+               return -1;
+       if (zpos_left > zpos_right)
+               return 1;
+       if (plane_left->drm_plane->plane_id < plane_right->drm_plane->plane=
_id)
+               return -1;
+       if (plane_left->drm_plane->plane_id > plane_right->drm_plane->plane=
_id)
+               return 1;
+       return 0;
+}
+
 /* Common test setup. */
 static void test_init(data_t *data, igt_crtc_t *crtc, igt_output_t *output=
,
                       unsigned int flags)
@@ -99,9 +149,20 @@ static void test_init(data_t *data, igt_crtc_t *crtc, i=
gt_output_t *output,

         data->primary =3D igt_crtc_get_plane_type(data->crtc,
                                                 DRM_PLANE_TYPE_PRIMARY);
-       if (flags & TEST_OVERLAY)
+       data->overlay =3D NULL;
+       memset(data->overlays, 0, sizeof(data->overlays));
+       if (flags & TEST_MPO) {
+               for (int i =3D 0; i < ARRAY_SIZE(data->overlays); i++)
+                       data->overlays[i] =3D
+                               igt_crtc_get_plane_type_index(data->crtc,
+                                                             DRM_PLANE_TYP=
E_OVERLAY,
+                                                             i);
+               qsort(data->overlays, ARRAY_SIZE(data->overlays),
+                     sizeof(data->overlays[0]), plane_zpos_cmp);
+       } else if (flags & TEST_OVERLAY) {
                 data->overlay =3D igt_crtc_get_plane_type(data->crtc,
                                                         DRM_PLANE_TYPE_OVE=
RLAY);
+       }
         data->cursor =3D igt_crtc_get_plane_type(data->crtc,
                                                DRM_PLANE_TYPE_CURSOR);

@@ -127,10 +188,40 @@ static void test_fini(data_t *data)
         igt_plane_set_fb(data->primary, NULL);
         if (data->overlay)
                 igt_plane_set_fb(data->overlay, NULL);
+       for (int i =3D 0; i < ARRAY_SIZE(data->overlays); i++)
+               if (data->overlays[i])
+                       igt_plane_set_fb(data->overlays[i], NULL);
         igt_plane_set_fb(data->cursor, NULL);
         igt_display_commit2(&data->display, COMMIT_ATOMIC);
 }

+static rect_t quadrant_rect(const data_t *data, enum quadrant quadrant)
+{
+       int split_x =3D (data->mode->hdisplay + 1) / 2;
+       int split_y =3D (data->mode->vdisplay + 1) / 2;
+       rect_t rect =3D {
+               .x =3D quadrant =3D=3D TOP_RIGHT || quadrant =3D=3D BOTTOM_=
RIGHT ?
+                    split_x : 0,
+               .y =3D quadrant =3D=3D BOTTOM_LEFT || quadrant =3D=3D BOTTO=
M_RIGHT ?
+                    split_y : 0,
+       };
+
+       rect.w =3D rect.x ? data->mode->hdisplay - split_x : split_x;
+       rect.h =3D rect.y ? data->mode->vdisplay - split_y : split_y;
+       return rect;
+}
+
+static pos_t quadrant_cursor_pos(const data_t *data, int size,
+                                enum quadrant quadrant)
+{
+       rect_t rect =3D quadrant_rect(data, quadrant);
+
+       return (pos_t) {
+               .x =3D rect.x + (rect.w - size) / 2,
+               .y =3D rect.y + (rect.h - size) / 2,
+       };
+}
+
 /*
  * Draws white and gray (if overlay FB is given) on the primary FB.
  * Draws a magenta square where the cursor should be over top both planes.
@@ -239,10 +330,117 @@ static void test_cursor_spots(data_t *data, int size=
, unsigned int flags)
         }
 }

+static void set_mpo_overlays(data_t *data, int phase)
+{
+       for (int i =3D 0; i < ARRAY_SIZE(data->overlays); i++) {
+               rect_t rect =3D quadrant_rect(data, mpo_slots[phase][i]);
+
+               igt_plane_set_fb(data->overlays[i], &data->mpo_fbs[i]);
+               igt_plane_set_position(data->overlays[i], rect.x, rect.y);
+               igt_plane_set_size(data->overlays[i], rect.w, rect.h);
+               igt_fb_set_position(&data->mpo_fbs[i], data->overlays[i], 0=
, 0);
+               igt_fb_set_size(&data->mpo_fbs[i], data->overlays[i],
+                               rect.w, rect.h);
+       }
+}
+
+static void disable_mpo_planes(data_t *data)
+{
+       for (int i =3D 0; i < ARRAY_SIZE(data->overlays); i++)
+               igt_plane_set_fb(data->overlays[i], NULL);
+       igt_plane_set_fb(data->cursor, NULL);
+}
+
+static void draw_mpo_reference(data_t *data, int phase, pos_t cursor_pos,
+                              int cursor_size)
+{
+       cairo_t *cr =3D igt_get_cairo_ctx(data->drm_fd, &data->ref_fb);
+
+       igt_paint_color(cr, 0, 0, data->ref_fb.width, data->ref_fb.height,
+                       1.0, 1.0, 1.0);
+
+       for (int i =3D 0; i < ARRAY_SIZE(data->overlays); i++) {
+               rect_t rect =3D quadrant_rect(data, mpo_slots[phase][i]);
+
+               igt_paint_color(cr, rect.x, rect.y, rect.w, rect.h,
+                               mpo_colors[i][0], mpo_colors[i][1],
+                               mpo_colors[i][2]);
+       }
+
+       igt_paint_color(cr, cursor_pos.x, cursor_pos.y,
+                       cursor_size, cursor_size, 1.0, 0.0, 1.0);
+       igt_put_cairo_ctx(cr);
+}
+
+static void test_cursor_mpo(data_t *data, int size)
+{
+       igt_crc_t references[3][QUADRANT_COUNT];
+       igt_crc_t test_crc;
+       const enum quadrant positions[] =3D {
+               BOTTOM_RIGHT,
+               TOP_LEFT,
+               TOP_RIGHT,
+               BOTTOM_LEFT,
+       };
+
+       igt_pipe_crc_start(data->pipe_crc);
+
+       /*
+        * Capture every software-composited reference before enabling the
+        * overlays. This leaves the hardware pass free to switch overlay
+        * topology while the native cursor remains enabled.
+        */
+       for (int phase =3D 0; phase < ARRAY_SIZE(mpo_slots); phase++) {
+               for (int i =3D 0; i < ARRAY_SIZE(positions); i++) {
+                       pos_t cursor_pos =3D
+                               quadrant_cursor_pos(data, size, positions[i=
]);
+
+                       draw_mpo_reference(data, phase, cursor_pos, size);
+                       igt_plane_set_fb(data->primary, &data->ref_fb);
+                       disable_mpo_planes(data);
+                       igt_display_commit_atomic(&data->display, 0, NULL);
+                       igt_pipe_crc_get_current(data->drm_fd, data->pipe_c=
rc,
+                                                &references[phase][i]);
+               }
+       }
+
+       igt_plane_set_fb(data->primary, &data->pfb);
+
+       for (int phase =3D 0; phase < ARRAY_SIZE(mpo_slots); phase++) {
+               set_mpo_overlays(data, phase);
+
+               for (int i =3D 0; i < ARRAY_SIZE(positions); i++) {
+                       pos_t cursor_pos =3D
+                               quadrant_cursor_pos(data, size, positions[i=
]);
+
+                       /*
+                        * The first commit for each phase switches overlay
+                        * positions with the cursor on the bottom-right pi=
pe.
+                        * Subsequent commits only move the cursor.
+                        */
+                       igt_plane_set_fb(data->cursor, &data->cfb);
+                       igt_plane_set_position(data->cursor,
+                                              cursor_pos.x, cursor_pos.y);
+                       igt_display_commit_atomic(&data->display, 0, NULL);
+
+                       if (is_amdgpu_device(data->drm_fd))
+                               igt_wait_for_vblank_count(data->crtc, 1);
+
+                       igt_pipe_crc_get_current(data->drm_fd, data->pipe_c=
rc,
+                                                &test_crc);
+                       igt_assert_crc_equal(&references[phase][i], &test_c=
rc);
+               }
+       }
+
+       igt_pipe_crc_stop(data->pipe_crc);
+}
+
 static void test_cleanup(data_t *data)
 {
         igt_remove_fb(data->drm_fd, &data->cfb);
         igt_remove_fb(data->drm_fd, &data->ofb);
+       for (int i =3D 0; i < ARRAY_SIZE(data->mpo_fbs); i++)
+               igt_remove_fb(data->drm_fd, &data->mpo_fbs[i]);
         igt_remove_fb(data->drm_fd, &data->pfb);
         igt_remove_fb(data->drm_fd, &data->ref_fb);
 }
@@ -257,6 +455,9 @@ static void test_cursor(data_t *data, int size, unsigne=
d int flags)
         sw =3D data->mode->hdisplay;
         sh =3D data->mode->vdisplay;

+       igt_skip_on((flags & TEST_MPO) &&
+                   (size > sw / 2 || size > sh / 2));
+
         test_cleanup(data);

         igt_create_fb(data->drm_fd, sw, sh, DRM_FORMAT_XRGB8888,
@@ -265,7 +466,19 @@ static void test_cursor(data_t *data, int size, unsign=
ed int flags)
         igt_create_color_fb(data->drm_fd, sw, sh, DRM_FORMAT_XRGB8888,
                             DRM_FORMAT_MOD_LINEAR, 1.0, 1.0, 1.0, &data->p=
fb);

-       if (flags & TEST_OVERLAY) {
+       if (flags & TEST_MPO) {
+               int width =3D (sw + 1) / 2;
+               int height =3D (sh + 1) / 2;
+
+               for (int i =3D 0; i < ARRAY_SIZE(data->mpo_fbs); i++)
+                       igt_create_color_fb(data->drm_fd, width, height,
+                                           DRM_FORMAT_XRGB8888,
+                                           DRM_FORMAT_MOD_LINEAR,
+                                           mpo_colors[i][0],
+                                           mpo_colors[i][1],
+                                           mpo_colors[i][2],
+                                           &data->mpo_fbs[i]);
+       } else if (flags & TEST_OVERLAY) {
                 int width =3D (flags & TEST_VIEWPORT) ? data->rect.w + pad=
 : data->rect.w;
                 int height =3D (flags & TEST_VIEWPORT) ? data->rect.h + pa=
d : data->rect.h;

@@ -281,7 +494,10 @@ static void test_cursor(data_t *data, int size, unsign=
ed int flags)
                             data->crtc);
         igt_display_commit2(&data->display, COMMIT_ATOMIC);

-       test_cursor_spots(data, size, flags);
+       if (flags & TEST_MPO)
+               test_cursor_mpo(data, size);
+       else
+               test_cursor_spots(data, size, flags);
 }

 int igt_main()
@@ -304,6 +520,9 @@ int igt_main()
                 { "viewport", TEST_PRIMARY | TEST_OVERLAY | TEST_VIEWPORT,
                   "Tests atomic cursor positioning on primary plane and ov=
erlay plane "
                   "with buffer larger than viewport used for display" },
+               { "multi-overlay", TEST_PRIMARY | TEST_MPO,
+                 "Tests native cursor positioning while switching three ov=
erlay "
+                 "planes between quadrant positions" },
         };

         igt_fixture() {
@@ -334,6 +553,10 @@ int igt_main()
                                                              DRM_PLANE_TYP=
E_OVERLAY))
                                         continue;

+                               if ((tests[i].flags & TEST_MPO) &&
+                                   igt_crtc_count_plane_type(crtc, DRM_PLA=
NE_TYPE_OVERLAY) < 3)
+                                       continue;
+
                                 igt_display_reset(display);

                                 igt_output_set_crtc(output,
--
2.34.1


--_000_BY5PR12MB42281469E60FB530A7B986CAF64A2BY5PR12MB4228namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div>
<div style=3D"font-family: Calibri; text-align: left; color: rgb(0, 0, 255)=
; margin-left: 5pt; font-size: 10pt;">
AMD General</div>
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Hi <a href=3D"mailto:jani.nikula@intel.com" id=3D"OWAAM465195" class=3D"tWK=
Ou mention ms-bgc-nlr ms-fcl-b">
@jani.nikula@intel.com</a>,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Could you please review the AMD display / multi-overlay cursor coverage in =
this patch?</div>
<div id=3D"appendonsend"></div>
<div><br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Best regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Yuling</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Li, Yuling &lt;Yuling.Li@amd.com&gt;<br>
<b>Sent:</b> Friday, November 20, 2026 3:30 PM<br>
<b>To:</b> igt-dev@lists.freedesktop.org &lt;igt-dev@lists.freedesktop.org&=
gt;<br>
<b>Cc:</b> Prosyak, Vitaly &lt;Vitaly.Prosyak@amd.com&gt;; Li, Yuling &lt;Y=
uling.Li@amd.com&gt;<br>
<b>Subject:</b> [PATCH i-g-t] tests/kms_plane_cursor: add native cursor tes=
t with multiple overlays
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-size: 11pt;">Exercise native cursor visibility while thr=
ee overlay planes are<br>
switched between quadrant positions.<br>
<br>
This reproduces incorrect cursor suppression when a split overlay<br>
is mistaken for a split partner that covers the lower pipe.<br>
The issue exposed by this test was fixed in Linux kernel.<br>
<br>
Signed-off-by: Yuling Li &lt;Yuling.Li@amd.com&gt;<br>
---<br>
&nbsp;tests/kms_plane_cursor.c | 233 ++++++++++++++++++++++++++++++++++++++=
-<br>
&nbsp;1 file changed, 228 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/tests/kms_plane_cursor.c b/tests/kms_plane_cursor.c<br>
index 4b69f1a17..48e5a1c13 100644<br>
--- a/tests/kms_plane_cursor.c<br>
+++ b/tests/kms_plane_cursor.c<br>
@@ -24,7 +24,7 @@<br>
&nbsp; * TEST: kms plane cursor<br>
&nbsp; * Category: Display<br>
&nbsp; * Description: Tests cursor interactions with primary and overlay pl=
anes.<br>
- * Driver requirement: i915, xe<br>
+ * Driver requirement: i915, xe, amdgpu<br>
&nbsp; * Mega feature: General Display Features<br>
&nbsp; */<br>
&nbsp;<br>
@@ -37,6 +37,10 @@<br>
&nbsp; * SUBTEST: primary<br>
&nbsp; * Description: Tests atomic cursor positioning on primary plane<br>
&nbsp; *<br>
+ * SUBTEST: multi-overlay<br>
+ * Description: Tests native cursor positioning with three overlays arrang=
ed in<br>
+ *&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; quadrants while switching their positions<br>
+ *<br>
&nbsp; * SUBTEST: viewport<br>
&nbsp; * Description: Tests atomic cursor positioning on primary plane and =
overlay plane<br>
&nbsp; *&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp; with buffer larger than viewport used for display<br>
@@ -47,13 +51,14 @@<br>
&nbsp; *<br>
&nbsp; * Some assumptions made:<br>
&nbsp; * - Cursor planes can be placed on top of overlay planes<br>
- * - DRM index indicates z-ordering, higher index =3D higher z-order<br>
+ * - Overlay z-order follows zpos, with plane ID used to break ties<br>
&nbsp; */<br>
&nbsp;<br>
&nbsp;enum {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; TEST_PRIMARY =3D 0,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; TEST_OVERLAY =3D 1 &lt;&lt=
; 0,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; TEST_VIEWPORT =3D 1 &lt;&l=
t; 1,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; TEST_MPO =3D 1 &lt;&lt; 2,<br>
&nbsp;};<br>
&nbsp;<br>
&nbsp;typedef struct {<br>
@@ -73,6 +78,7 @@ typedef struct data {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_display_t display;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_t *primary;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_t *overlay;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_t *overlays[3];<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_t *cursor;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_output_t *output;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_crtc_t *crtc;<br>
@@ -81,6 +87,7 @@ typedef struct data {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_fb_t ref_fb;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_fb_t pfb;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_fb_t ofb;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_fb_t mpo_fbs[3];<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_fb_t cfb;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int drm_fd;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rect_t rect;<br>
@@ -88,6 +95,49 @@ typedef struct data {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint64_t max_curh;<br>
&nbsp;} data_t;<br>
&nbsp;<br>
+enum quadrant {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; TOP_LEFT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; TOP_RIGHT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; BOTTOM_LEFT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; BOTTOM_RIGHT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; QUADRANT_COUNT,<br>
+};<br>
+<br>
+static const enum quadrant mpo_slots[3][3] =3D {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; { TOP_RIGHT, BOTTOM_RIGHT, BOTTOM_LEF=
T },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; { BOTTOM_RIGHT, BOTTOM_LEFT, TOP_RIGH=
T },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; { BOTTOM_LEFT, TOP_RIGHT, BOTTOM_RIGH=
T },<br>
+};<br>
+<br>
+static const double mpo_colors[3][3] =3D {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; { 0.25, 0.25, 0.25 },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; { 0.50, 0.50, 0.50 },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; { 0.75, 0.75, 0.75 },<br>
+};<br>
+<br>
+static int plane_zpos_cmp(const void *left, const void *right)<br>
+{<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_t *plane_left =3D *(igt_pla=
ne_t * const *)left;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_t *plane_right =3D *(igt_pl=
ane_t * const *)right;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint64_t zpos_left =3D 0, zpos_right =
=3D 0;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (igt_plane_has_prop(plane_left, IG=
T_PLANE_ZPOS) &amp;&amp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_has=
_prop(plane_right, IGT_PLANE_ZPOS)) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; zpos_left =3D igt_plane_get_prop(plane_left, IGT_PLANE_ZPOS);<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; zpos_right =3D igt_plane_get_prop(plane_right, IGT_PLANE_ZPOS);<=
br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (zpos_left &lt; zpos_right)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; return -1;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (zpos_left &gt; zpos_right)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; return 1;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (plane_left-&gt;drm_plane-&gt;plan=
e_id &lt; plane_right-&gt;drm_plane-&gt;plane_id)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; return -1;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (plane_left-&gt;drm_plane-&gt;plan=
e_id &gt; plane_right-&gt;drm_plane-&gt;plane_id)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; return 1;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
+}<br>
+<br>
&nbsp;/* Common test setup. */<br>
&nbsp;static void test_init(data_t *data, igt_crtc_t *crtc, igt_output_t *o=
utput,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; unsigned int flag=
s)<br>
@@ -99,9 +149,20 @@ static void test_init(data_t *data, igt_crtc_t *crtc, i=
gt_output_t *output,<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; data-&gt;primary =3D igt_c=
rtc_get_plane_type(data-&gt;crtc,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; DRM_PLANE_T=
YPE_PRIMARY);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (flags &amp; TEST_OVERLAY)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; data-&gt;overlay =3D NULL;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; memset(data-&gt;overlays, 0, sizeof(d=
ata-&gt;overlays));<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (flags &amp; TEST_MPO) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(data-&gt;overlays); i++)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; data-&gt;overlay=
s[i] =3D<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_crtc_get_plane_type_index(data-&gt;crtc=
,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; DRM_PLANE_TYP=
E_OVERLAY,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; i);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; qsort(data-&gt;overlays, ARRAY_SIZE(data-&gt;overlays),<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sizeof(data-&gt;overlays[0])=
, plane_zpos_cmp);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } else if (flags &amp; TEST_OVERLAY) =
{<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; data-&gt;overlay =3D igt_crtc_get_plane_type(data-&gt=
;crtc,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; DRM_PLANE_TYPE_OVERLAY);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; data-&gt;cursor =3D igt_cr=
tc_get_plane_type(data-&gt;crtc,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; DRM_PLANE_TYPE_CU=
RSOR);<br>
&nbsp;<br>
@@ -127,10 +188,40 @@ static void test_fini(data_t *data)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb(data-&gt;=
primary, NULL);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (data-&gt;overlay)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb(data-&gt;overlay, NULL);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(d=
ata-&gt;overlays); i++)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (data-&gt;overlays[i])<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb=
(data-&gt;overlays[i], NULL);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb(data-&gt;=
cursor, NULL);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_display_commit2(&amp;d=
ata-&gt;display, COMMIT_ATOMIC);<br>
&nbsp;}<br>
&nbsp;<br>
+static rect_t quadrant_rect(const data_t *data, enum quadrant quadrant)<br=
>
+{<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int split_x =3D (data-&gt;mode-&gt;hd=
isplay + 1) / 2;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int split_y =3D (data-&gt;mode-&gt;vd=
isplay + 1) / 2;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rect_t rect =3D {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; .x =3D quadrant =3D=3D TOP_RIGHT || quadrant =3D=3D BOTTOM_RIGHT=
 ?<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; split_x : 0,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; .y =3D quadrant =3D=3D BOTTOM_LEFT || quadrant =3D=3D BOTTOM_RIG=
HT ?<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; split_y : 0,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; };<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rect.w =3D rect.x ? data-&gt;mode-&gt=
;hdisplay - split_x : split_x;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rect.h =3D rect.y ? data-&gt;mode-&gt=
;vdisplay - split_y : split_y;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return rect;<br>
+}<br>
+<br>
+static pos_t quadrant_cursor_pos(const data_t *data, int size,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; enum quadrant quadrant)<br>
+{<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rect_t rect =3D quadrant_rect(data, q=
uadrant);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return (pos_t) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; .x =3D rect.x + (rect.w - size) / 2,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; .y =3D rect.y + (rect.h - size) / 2,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; };<br>
+}<br>
+<br>
&nbsp;/*<br>
&nbsp; * Draws white and gray (if overlay FB is given) on the primary FB.<b=
r>
&nbsp; * Draws a magenta square where the cursor should be over top both pl=
anes.<br>
@@ -239,10 +330,117 @@ static void test_cursor_spots(data_t *data, int size=
, unsigned int flags)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;}<br>
&nbsp;<br>
+static void set_mpo_overlays(data_t *data, int phase)<br>
+{<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(d=
ata-&gt;overlays); i++) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; rect_t rect =3D quadrant_rect(data, mpo_slots[phase][i]);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_plane_set_fb(data-&gt;overlays[i], &amp;data-&gt;mpo_fbs[i])=
;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_plane_set_position(data-&gt;overlays[i], rect.x, rect.y);<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_plane_set_size(data-&gt;overlays[i], rect.w, rect.h);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_fb_set_position(&amp;data-&gt;mpo_fbs[i], data-&gt;overlays[=
i], 0, 0);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_fb_set_size(&amp;data-&gt;mpo_fbs[i], data-&gt;overlays[i],<=
br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rect.w, rect.h);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+}<br>
+<br>
+static void disable_mpo_planes(data_t *data)<br>
+{<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(d=
ata-&gt;overlays); i++)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_plane_set_fb(data-&gt;overlays[i], NULL);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb(data-&gt;cursor, NUL=
L);<br>
+}<br>
+<br>
+static void draw_mpo_reference(data_t *data, int phase, pos_t cursor_pos,<=
br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp; int cursor_size)<br>
+{<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cairo_t *cr =3D igt_get_cairo_ctx(dat=
a-&gt;drm_fd, &amp;data-&gt;ref_fb);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_paint_color(cr, 0, 0, data-&gt;re=
f_fb.width, data-&gt;ref_fb.height,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1.0, 1.0, 1.0);<=
br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(d=
ata-&gt;overlays); i++) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; rect_t rect =3D quadrant_rect(data, mpo_slots[phase][i]);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_paint_color(cr, rect.x, rect.y, rect.w, rect.h,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; mpo_colors[i][0], mpo_colors[i][1],<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; mpo_colors[i][2]);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_paint_color(cr, cursor_pos.x, cur=
sor_pos.y,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cursor_size, cur=
sor_size, 1.0, 0.0, 1.0);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_put_cairo_ctx(cr);<br>
+}<br>
+<br>
+static void test_cursor_mpo(data_t *data, int size)<br>
+{<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_crc_t references[3][QUADRANT_COUN=
T];<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_crc_t test_crc;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; const enum quadrant positions[] =3D {=
<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; BOTTOM_RIGHT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; TOP_LEFT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; TOP_RIGHT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; BOTTOM_LEFT,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; };<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_pipe_crc_start(data-&gt;pipe_crc)=
;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /*<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Capture every software-compos=
ited reference before enabling the<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * overlays. This leaves the har=
dware pass free to switch overlay<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * topology while the native cur=
sor remains enabled.<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; */<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (int phase =3D 0; phase &lt; ARRA=
Y_SIZE(mpo_slots); phase++) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(positions); i++) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; pos_t cursor_pos=
 =3D<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; quadrant_cursor_pos(data, size, positions[i=
]);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; draw_mpo_referen=
ce(data, phase, cursor_pos, size);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb=
(data-&gt;primary, &amp;data-&gt;ref_fb);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; disable_mpo_plan=
es(data);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_display_comm=
it_atomic(&amp;data-&gt;display, 0, NULL);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_pipe_crc_get=
_current(data-&gt;drm_fd, data-&gt;pipe_crc,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;references[=
phase][i]);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb(data-&gt;primary, &a=
mp;data-&gt;pfb);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (int phase =3D 0; phase &lt; ARRA=
Y_SIZE(mpo_slots); phase++) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; set_mpo_overlays(data, phase);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(positions); i++) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; pos_t cursor_pos=
 =3D<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; quadrant_cursor_pos(data, size, positions[i=
]);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /*<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * The firs=
t commit for each phase switches overlay<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * position=
s with the cursor on the bottom-right pipe.<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Subseque=
nt commits only move the cursor.<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; */<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_fb=
(data-&gt;cursor, &amp;data-&gt;cfb);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_plane_set_po=
sition(data-&gt;cursor,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cursor_pos.x, cursor_pos.y);=
<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_display_comm=
it_atomic(&amp;data-&gt;display, 0, NULL);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (is_amdgpu_de=
vice(data-&gt;drm_fd))<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_wait_for_vblank_count(data-&gt;crtc, 1)=
;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_pipe_crc_get=
_current(data-&gt;drm_fd, data-&gt;pipe_crc,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;test_crc);<=
br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_assert_crc_e=
qual(&amp;references[phase][i], &amp;test_crc);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_pipe_crc_stop(data-&gt;pipe_crc);=
<br>
+}<br>
+<br>
&nbsp;static void test_cleanup(data_t *data)<br>
&nbsp;{<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_remove_fb(data-&gt;drm=
_fd, &amp;data-&gt;cfb);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_remove_fb(data-&gt;drm=
_fd, &amp;data-&gt;ofb);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(d=
ata-&gt;mpo_fbs); i++)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; igt_remove_fb(data-&gt;drm_fd, &amp;data-&gt;mpo_fbs[i]);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_remove_fb(data-&gt;drm=
_fd, &amp;data-&gt;pfb);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_remove_fb(data-&gt;drm=
_fd, &amp;data-&gt;ref_fb);<br>
&nbsp;}<br>
@@ -257,6 +455,9 @@ static void test_cursor(data_t *data, int size, unsigne=
d int flags)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sw =3D data-&gt;mode-&gt;h=
display;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sh =3D data-&gt;mode-&gt;v=
display;<br>
&nbsp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_skip_on((flags &amp; TEST_MPO) &a=
mp;&amp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (size &gt; sw / 2 || size &gt; sh / 2));=
<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; test_cleanup(data);<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_create_fb(data-&gt;drm=
_fd, sw, sh, DRM_FORMAT_XRGB8888,<br>
@@ -265,7 +466,19 @@ static void test_cursor(data_t *data, int size, unsign=
ed int flags)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_create_color_fb(data-&=
gt;drm_fd, sw, sh, DRM_FORMAT_XRGB8888,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; DRM_FORMAT_MOD_LINEAR, 1.0, 1.0, 1.0, &amp;data-&gt;pfb)=
;<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (flags &amp; TEST_OVERLAY) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (flags &amp; TEST_MPO) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; int width =3D (sw + 1) / 2;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; int height =3D (sh + 1) / 2;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; for (int i =3D 0; i &lt; ARRAY_SIZE(data-&gt;mpo_fbs); i++)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_create_color=
_fb(data-&gt;drm_fd, width, height,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; DRM_FORMAT_XRGB8888,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; DRM_FORMAT_MOD_LINEAR,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; mpo_colors[i][0],<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; mpo_colors[i][1],<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; mpo_colors[i][2],<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;data-&gt;mpo_fbs[i]);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } else if (flags &amp; TEST_OVERLAY) =
{<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; int width =3D (flags &amp; TEST_VIEWPORT) ? data-&gt;=
rect.w + pad : data-&gt;rect.w;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; int height =3D (flags &amp; TEST_VIEWPORT) ? data-&gt=
;rect.h + pad : data-&gt;rect.h;<br>
&nbsp;<br>
@@ -281,7 +494,10 @@ static void test_cursor(data_t *data, int size, unsign=
ed int flags)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; data-&gt;crtc);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_display_commit2(&amp;d=
ata-&gt;display, COMMIT_ATOMIC);<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; test_cursor_spots(data, size, flags);=
<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (flags &amp; TEST_MPO)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; test_cursor_mpo(data, size);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; test_cursor_spots(data, size, flags);<br>
&nbsp;}<br>
&nbsp;<br>
&nbsp;int igt_main()<br>
@@ -304,6 +520,9 @@ int igt_main()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; { &quot;viewport&quot;, TEST_PRIMARY | TEST_OVERLAY |=
 TEST_VIEWPORT,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;Tests atomic cursor positioning on =
primary plane and overlay plane &quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;with buffer larger than viewport us=
ed for display&quot; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; { &quot;multi-overlay&quot;, TEST_PRIMARY | TEST_MPO,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; &quot;Tests native cursor positioning while switchin=
g three overlay &quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; &quot;planes between quadrant positions&quot; },<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; };<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_fixture() {<br>
@@ -334,6 +553,10 @@ int igt_main()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; DRM_PLAN=
E_TYPE_OVERLAY))<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; continue;<br>
&nbsp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ((tests[i].flags &amp; TEST_MPO) &amp;&a=
mp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_crtc_count_plan=
e_type(crtc, DRM_PLANE_TYPE_OVERLAY) &lt; 3)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp; continue;<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_display_reset(display);<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; igt_output_set_crtc(output,<br>
--<br>
2.34.1<br>
<br>
</div>
</body>
</html>

--_000_BY5PR12MB42281469E60FB530A7B986CAF64A2BY5PR12MB4228namp_--
