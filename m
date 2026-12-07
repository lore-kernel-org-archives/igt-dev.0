Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BF0606A321
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=thyj8z8X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BBA110EACB;
	Mon,  7 Dec 2026 15:06:46 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013067.outbound.protection.outlook.com
 [40.93.201.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8287410E9CF
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 15:05:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PKo7H18nw2CffzC4ozbg7GM6FcCT0LVfrubQGOLftjR3XYGitY51NROknkRGEaXeWzd37NZ2ymdX8tl539o0JULuB9MgpYxL2cW01kqJkTI46zKJvjXjiLQEPeGMNdXO+8TjUXnIsKGM0+sRmaBTTsVs6HV6abLZvsRoWpIirVHuzCRZR/+uMganSWUzxYz7Zqp0ADzlaz30Dg53Y8lua74ry+tJMuDXGQ4qxzCgmvN0LpV2fzIjid4MIyskjhmZSovwQgPMzaks4HPQwTdsjreK4ea/pgfTN2a0H1FVe5J03VxkNx9cv5CQOvrAWurg37uWvJPlz4jE8qyDueMZxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/sgQwrkj6eeARWW9GD4lvi5Y119WdeVDuRPvxKLzjyA=;
 b=CBvI9mUYo9g9UQPnRJwTAlqMSMxHN05zWCLTq/gPGknhwHC02rdi38y+z6orASCgL/0mxhplG4Q4izYW4a+yydl1kUh/Gh0jmd7cO4SkzSNDZ16iwLeY2CW2PHYSU0HSeUAdDSWbB81S4ESYdtDSHrGL7I36t3yGoYCMtTNW0jybgZhK4S+sGhIGWJFJ5iuyfFd8cf3o/1wlnCGql5LrIJepG9GA0SGplBfAvtNOGogrVI9WQ9nDFIXTmA9C37Oq+99zWKSS8OanOsxZGVM+akKCBmgQ5ZJuGq1Eoow/KwUjkNDeufEXEub0Hy2ypmLHJEO2Uqt8o1ogF9FjoyQksA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/sgQwrkj6eeARWW9GD4lvi5Y119WdeVDuRPvxKLzjyA=;
 b=thyj8z8XcUMy24lcqi56s6EWrm1movLsawMCZWc1Vi1TZ7JNBbYTHzxOdnmiQLY8ktnOfxil67da/+r/l+bGJi2gEGv4eGzY7Ph4+3O7qLu2vE+WggEupAR8rzwvaYo+WZPQ/mMxJW9lb5Iav1Isg4LaXUoO6ZBliH4TxP5Kqiw=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by CH8PR12MB9744.namprd12.prod.outlook.com
 (2603:10b6:610:27a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:05:34 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:05:34 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 07/10] tests/amd/criu: Add userptr tests
Thread-Topic: [PATCH i-g-t 07/10] tests/amd/criu: Add userptr tests
Thread-Index: AQHdYv3j0j+4iD9rME+MQtk3rAEY2rdR8rEu
Date: Mon, 7 Dec 2026 15:05:34 +0000
Message-ID: <CHAPR12MB99924758CD75AA1550F354CC6BEF572@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-8-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-8-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T15:05:34.099Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|CH8PR12MB9744:EE_
x-ms-office365-filtering-correlation-id: a4849767-0603-40cf-946c-08df54738b47
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|22082099003|18002099003|261021123027099003|56012099006|10067099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: bcq4mTebUBlFWimG9qS6jjVM2d37fmA5Lc9Rt41jdiho1EoxtjncNd6RG/0yXt/wewAb5zdie8sFtpBp0Umc2A7YidUOCPNazr1SG1YSOUfsIpAGEEb2sUFZ9xnBB34EwV3GrA66O/SJ94dRs6wim5drptga9sKQaTDJIHu30EWf+CJQnVIDIEuJWeA6yTxsldwtTjXMtEhPLuMh4qxK1VCY0Hm/ctLK+CKNNEabM7bnSN+2JoPiOlOoaHOehEGUMcFW5c/WaRPigTx274+/Lw0MY5NLUH1yWfRCNMVklvUn3Rs1t76ntGwCmGnyC1HvtzGr6hH3fG/C3byWYPrYkIg4ixBKOtdbudqGcvDB4jHv+d5kL9zcutkJL8uG+L9oIRllawFLhrTjRSmBfeszK93VJoKRluwaJXIFM3rQV/+KMEOe9hOc8PPOvEiyhIwXlbqlqdRx0mpmAf+7oERHS99gmgIdKmDoVdvdJNtCmnS37PpcNhMRQBIeZLBNNjYUCWLtHmmLDXrlC104znWmsFjxd7ZbUlcbMJL3a0ZNSaSDciDFMoDEPPlBq+cklbCfAv9LHCzQRohjgXImm/dPWlWvAajJydzv4fLFyxcm/8l3I75PV0EFPoIVYnTkDnwxxC6jcOyJ3COdAUMp3i6tPe71hiBmGAgwTnE8QikPB7gIE06xjSQ/PX06lm/DIdAUURtLlHZzokbZOI+ntYBvtFedGrQrUjPAkY5A0O5gCy0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(22082099003)(18002099003)(261021123027099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?IcZ90Cc0f2NzLJoirXCyU8rAxhcRUYMOB+H2hoMboAe1WNrcdeJe6mHBDIaU?=
 =?us-ascii?Q?2Ns2gYzQh+BL663DqrEWOH2Faryqz0J+QjWe8QzAvZD++HMf5BruUSpSiwcq?=
 =?us-ascii?Q?2I2/WvTRg6mVWFx4E1Knn4wmXPZ6L7ZiZW+Fqsy5n+bn/OyYJAvXiGYNW3H4?=
 =?us-ascii?Q?f50DpjKqBEfu4FA3GL3Emu7aiFUgOxNnBjwys3mdFJtpuul5p8x01YeeCgBp?=
 =?us-ascii?Q?pNPoxxICzzpsbGBkz4rNCKFb9Lt2o/ALWKyRcsLqZAwYsiQH2mkxZDn4INz2?=
 =?us-ascii?Q?5JsGbrMwGARJhUnhsh7+OxK8MiyCbDNs+RqgoredR3Kkw0q6xh0S2PR4qc3d?=
 =?us-ascii?Q?nidmFNYBW4dvDvojR1ErXpoM9TBZJPFvH1uKe6x8KmSxYQ5iBkVqtCeHT06/?=
 =?us-ascii?Q?i9rcFb1bto07yUhCpMC7Hw665z8m8Hsm1RVvnCF/gzWJvsDwg/jBETvaWEG7?=
 =?us-ascii?Q?jVyPmmC/PDuqzvmebV3tpgwOXVTewhmLt54ipEWeFvW11uu0IIZULtYYwh4V?=
 =?us-ascii?Q?Tju/MLYgGpk8Es6+l2P5HiWSrfpnbYQIryw8seARRoLYL/9A2Hy+Cr6mF8nJ?=
 =?us-ascii?Q?EekehzJX5zEXJqv8wgt9Tbzb2PkB2YIxa9x0nx/qeQeoq0pmjDgl//wMdXcw?=
 =?us-ascii?Q?EztteveB04ol9Vbj8yEe1bWM6jR3oVRJWbyN/jVlLFNvMOs2zuerPA0cK2yG?=
 =?us-ascii?Q?kiMsJTATCzl9WgKhwg6EVVehYWUclZWzDE1Pltt1NUcnBbY7hGT/0F6rRry5?=
 =?us-ascii?Q?s9B+Uv5m6ytB7kxhVR7ktEANYRpX3KEZWnBDsrtLgN7kE8W/R20HE5Vs1AaV?=
 =?us-ascii?Q?TDLiOWE7eu5+iYMaN6v7LZa0Eo98H/35AiEZNuicDQxO51W/Md0OEEtUPbSN?=
 =?us-ascii?Q?bvGzAnkUYfS7wRYIMysb0MiCKk0ty0Bq1rcmBiZ/1a3HAM3xd0Op6DbmvcL4?=
 =?us-ascii?Q?bbIe05fNL+TXbUG8zeeV/403gBDO2e/tNPhi9F44WedvoNWEkWTtXEDQrqqb?=
 =?us-ascii?Q?7adPlUJYvlWFW7NZgoDMK2Ul5O9eWup+2cXfpriFG5LNHwIOI4uI3TSFLecN?=
 =?us-ascii?Q?Egvy1ep1VKMH6yPKei9CVRUSbyttXZgBaXDYhz2HRC8kDGfSMdtES8+bApPB?=
 =?us-ascii?Q?Dzc6wbEFpafK8ChgTvMol7hF7Z//z14dz3xLzucmjZ1qcFAZFtACK88qcpYQ?=
 =?us-ascii?Q?N2C5riWIc7iJzrp/qSrOeLS21tqp5n5d6Bd8IYBFll/tWHyBKiFaADstRHXp?=
 =?us-ascii?Q?Yj2Ucc9dg9XO6otkbY2ldibDkLG/uGjFYCQVwp6FDXXQvuo4ekvDW+VIh7tQ?=
 =?us-ascii?Q?1cIAyHo+S/UDxu2nS+QTovSG+iSOB4EdRyPwnC7Htfq1EANM4aZpTSAKP5B+?=
 =?us-ascii?Q?qsn0TfQtqg+apRhN1R2CRhi7AwGErj2Uy1AUbXEHIEal1KQnT3b6W6hoX5xX?=
 =?us-ascii?Q?bJqPsdT2cFWcDdOlxKdAUVIoOC1QEJGtG6QzbF8z/AlX0JDyYTakekhin0Su?=
 =?us-ascii?Q?Daqm0JWAtK5xbW6PzEsVeFUNf40BOkghr+w9lPS1BOeY8R8yp9uje2oDFfn+?=
 =?us-ascii?Q?jbO2u1zkvLxIoKGf71WV0Qc7qIowNvk4Ux7Rg6scGcEgUn+8wUlCXjSXLmk2?=
 =?us-ascii?Q?iPbNtMXY+5YWlcRPjVDKmWu6wHqn7lDXoZXFi59HlwOEX8mlJWlPZXwGL2UO?=
 =?us-ascii?Q?s3LvfdLPnp47o3oj5rArdYcCMqdx0KGXUhtj41CG9X37jdNR?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4849767-0603-40cf-946c-08df54738b47
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:05:34.4585 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ow6nIAVLkxh/7MkTS6Z1fuFHuhcSktty2z9GxGALPcnZ2baseTEP1PS5mzaBNLSP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9744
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Also looks good to me

Patch is
Reviewed-by: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 07/10] tests/amd/criu: Add userptr tests

Add a subtest which instantiates an userptr buffer object and the second
one which verifies the object is accessible post restore both from the CPU
and from the GPU.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 tests/amdgpu/amd_criu.c | 115 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 106 insertions(+), 9 deletions(-)

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
index c37ab9c4758b..c9e3f2592c92 100644
--- a/tests/amdgpu/amd_criu.c
+++ b/tests/amdgpu/amd_criu.c
@@ -9,6 +9,9 @@
 #include <amdgpu.h>
 #include <amdgpu_drm.h>

+#include "lib/amdgpu/amd_memory.h"
+#include "lib/amdgpu/amd_sdma.h"
+
 static void wait_checkpoint(void)
 {
        igt_info("Waiting for checkpoint or key...\n");
@@ -22,24 +25,42 @@ static void wait_checkpoint(void)
 #define MMAP_BO                (1 << 2)
 #define DO_FORK                (1 << 3)
 #define MULTI_BO       (1 << 4)
+#define TEST_USERPTR   (1 << 5)
+#define POST_TOUCH     (1 << 6)
+#define POST_SUBMIT    (1 << 7)

 static void basic(amdgpu_device_handle dev, unsigned int flags)
 {
        const int num_bos =3D (flags & MULTI_BO) ? 10 : 1;
        amdgpu_bo_handle bo[10];
        amdgpu_va_handle va[10];
+       void *userptr[10];
        uint64_t gva[10];
-       void *addr;
+       long page_size;
+       void *addr[10];
        int i, ret;

+       page_size =3D sysconf(_SC_PAGESIZE);
+       igt_assert(page_size > 0);
+
        if (flags & CREATE_BO) {
-               struct amdgpu_bo_alloc_request alloc =3D {
-                       .alloc_size =3D BUFFER_SIZE,
-                       .preferred_heap =3D AMDGPU_GEM_DOMAIN_GTT,
-               };
-
                for (i =3D 0; i < num_bos; i++) {
-                       ret =3D amdgpu_bo_alloc(dev, &alloc, &bo[i]);
+                       if (flags & TEST_USERPTR) {
+                               ret =3D posix_memalign(&userptr[i], page_si=
ze,
+                                                    BUFFER_SIZE);
+                               igt_assert_eq(ret, 0);
+                               ret =3D amdgpu_create_bo_from_user_mem(dev,
+                                                                    userpt=
r[i],
+                                                                    BUFFER=
_SIZE,
+                                                                    &bo[i]=
);
+                       } else {
+                               struct amdgpu_bo_alloc_request alloc =3D {
+                                       .alloc_size =3D BUFFER_SIZE,
+                                       .preferred_heap =3D AMDGPU_GEM_DOMA=
IN_GTT,
+                               };
+
+                               ret =3D amdgpu_bo_alloc(dev, &alloc, &bo[i]=
);
+                       }
                        igt_assert_eq(ret, 0);
                }
        }
@@ -60,7 +81,7 @@ static void basic(amdgpu_device_handle dev, unsigned int =
flags)

        if (flags & MMAP_BO) {
                for (i =3D 0; i < num_bos; i++) {
-                       ret =3D amdgpu_bo_cpu_map(bo[i], &addr);
+                       ret =3D amdgpu_bo_cpu_map(bo[i], &addr[i]);
                        igt_assert_eq(ret, 0);
                }
        }
@@ -76,6 +97,70 @@ static void basic(amdgpu_device_handle dev, unsigned int=
 flags)
                wait_checkpoint();
        }

+       if (flags & POST_TOUCH) {
+               igt_require(flags & (TEST_USERPTR | MMAP_BO));
+
+               if (flags & TEST_USERPTR) {
+                       for (i =3D 0; i < num_bos; i++)
+                               memset(userptr[i], 0, BUFFER_SIZE);
+               }
+
+               if (flags & MMAP_BO) {
+                       for (i =3D 0; i < num_bos; i++)
+                               memset(addr[i], 0, BUFFER_SIZE);
+               }
+       }
+
+       if (flags & POST_SUBMIT) {
+               struct amdgpu_cs_ib_info ib =3D {};
+               struct amdgpu_cs_request cs =3D {};
+               amdgpu_context_handle context;
+               amdgpu_bo_list_handle bo_list;
+               amdgpu_bo_handle handles[num_bos + 1];
+               amdgpu_bo_handle ib_handle;
+               amdgpu_va_handle va_handle;
+               uint32_t *ib_cpu;
+               uint64_t ib_mc;
+
+               ret =3D amdgpu_cs_ctx_create(dev, &context);
+               igt_assert_eq(ret, 0);
+
+               ret =3D amdgpu_bo_alloc_and_map(dev, 4096, 4096,
+                                             AMDGPU_GEM_DOMAIN_GTT, 0,
+                                             &ib_handle, (void **)&ib_cpu,
+                                             &ib_mc, &va_handle);
+               igt_assert_eq(ret, 0);
+
+               for (i =3D 0; i < num_bos; i++)
+                       handles[i] =3D bo[i];
+               handles[i] =3D ib_handle;
+
+               ret =3D amdgpu_bo_list_create(dev, num_bos + 1, handles, NU=
LL,
+                                           &bo_list);
+               igt_assert_eq(ret, 0);
+
+               *ib_cpu =3D SDMA_NOP;
+
+               ib.ib_mc_address =3D ib_mc;
+               ib.size =3D 1;
+
+               cs.ip_type =3D AMDGPU_HW_IP_DMA;
+               cs.number_of_ibs =3D 1;
+               cs.ibs =3D &ib;
+               cs.resources =3D bo_list;
+
+               ret =3D amdgpu_cs_submit(context, 0, &cs, 1);
+               igt_assert_eq(ret, 0);
+
+               amdgpu_bo_unmap_and_free(ib_handle, va_handle, ib_mc, 4096)=
;
+
+               ret =3D amdgpu_bo_list_destroy(bo_list);
+               igt_assert_eq(ret, 0);
+
+               ret =3D amdgpu_cs_ctx_free(context);
+               igt_assert_eq(ret, 0);
+       }
+
        if (flags & MMAP_BO) {
                for (i =3D 0; i < num_bos; i++)
                        amdgpu_bo_cpu_unmap(bo[i]);
@@ -90,8 +175,12 @@ static void basic(amdgpu_device_handle dev, unsigned in=
t flags)
        }

        if (flags & CREATE_BO) {
-               for (i =3D 0; i < num_bos; i++)
+               for (i =3D 0; i < num_bos; i++) {
                        amdgpu_bo_free(bo[i]);
+
+                       if (flags & TEST_USERPTR)
+                               free(userptr[i]);
+               }
        }
 }

@@ -118,6 +207,14 @@ int igt_main()
        igt_subtest("one-bo")
                basic(dev, CREATE_BO);

+       igt_describe("Create one userptr object");
+       igt_subtest("one-userptr")
+               basic(dev, CREATE_BO | TEST_USERPTR);
+
+       igt_describe("Submit with one userptr object");
+       igt_subtest("submit-one-userptr")
+               basic(dev, CREATE_BO | TEST_USERPTR | POST_TOUCH | POST_SUB=
MIT);
+
        igt_describe("Map one buffer object");
        igt_subtest("map-one")
                basic(dev, CREATE_BO | MAP_BO);
--
2.56.0

