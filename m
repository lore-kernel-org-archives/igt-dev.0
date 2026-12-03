Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6BB606A32D
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yoCt9P7m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27B8D10E3A8;
	Thu,  3 Dec 2026 19:58:56 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012051.outbound.protection.outlook.com [52.101.48.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2A82112B5F
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 19:57:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jUyYBTvyclf/3xi9vOP9nG6X7ljFNpdirirl44u42dDr/rHjsKslMrT6t+aqVahwye4obh77SlMZnDw3BDSYmhQ34we/l7oiz3bqlsYOCyuLoYBWKjLenp1uo0fmchKFwhEsKUX4uEpjjyhq1p9tQDiGt0576fmAcGbzbwLgHgIFcrtJjFKEFgehIQJARtCrhGkWnJoM2fZggVXSgqmzM7zts5YO7csH6TK7srcgFunSrbUNvcphPe7tzG5IrKiVnLfLZoKCcg1p8vk+9NlOP0jxQv90NrOXLeC+dR/ufQGG9mfYPs94ZFlkvp4+EUZz3s4Ho5QFAW6IGqEVICjrpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W0u97M94Gzwrq5GfQSTGY/ioOutClJXTKgst7/urvrA=;
 b=r7Mq7QjPc9KdR3RUw2Xdf3MKok1hzBMP4yBBpqZ7PHvTu3wGK/WWhxUSTqlMEVaMVC54r7j1BRk+5xjME/crqvhyo6zuLQOgf6SNdDu1ZiYRAU/+HuV2LMVS+6kJVSQ6naVRU/0jIH1SChtqrIavEBBYXNkHCzp1D852dlGaNgBAaeubhDZHgTzpAcK3f4DkNOPec3qgecb2OXPVOUsczqc8pzJemofJqySPB4ZMx4w6GsIltjBzmjtpcPA+eqJIvnCwoo0GykwsP2INi5cI3efwUdbH9hFvIvh9DQKioFCDgeL2FeYqQIfFZgQDP+spyuCf3nmLPSMGfKcGZSKfUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W0u97M94Gzwrq5GfQSTGY/ioOutClJXTKgst7/urvrA=;
 b=yoCt9P7mK5KdzROinkn1/HcA0p+uXVbKZX7zIVidPtSjJ8sNwkGkO2WObp4NqOfqbpZA5CAEXRHVgN3FsUAOkDUcHOlsZo63r//tXOYf4NF+HlmWlWG5ytCMrm3OMgUh4uKDOrP+HfwMMrsSpD4ZpbqhWIyyrth+PU1uNJBC/60=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by DSVPR12MB999259.namprd12.prod.outlook.com
 (2603:10b6:8:423::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 19:57:46 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 19:57:46 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases
Thread-Topic: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases
Thread-Index: AQHdYv3kheY8dAVlfUegrWJOZNjEArdL+ov+
Date: Thu, 3 Dec 2026 19:57:46 +0000
Message-ID: <CHAPR12MB99924787C3868A45CABBC23EDCEF4B2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-6-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-6-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-03T19:57:45.995Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|DSVPR12MB999259:EE_
x-ms-office365-filtering-correlation-id: a6c8ae18-4a89-4951-d4fc-08df5177b37b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|261026140227099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261022075727099003|10067099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: Jd32SQwf0rvOWKXgwk74cu295WQL78gSGg4gRZALe7zCLLEkpX2lMhvc1eAwv+QkkVeo9BmaXQliGIg+8WbFGnzSrg7pmSEpQWgdUzuH/NbcS2iwrseYH6HEthx39a7dcqp13bQYs/98EHurY+5MRKgFoiQyC5Ky7/M6Ck+0ztWgbtGQ5k49r1WK4M/dCLdu99hkEwbFh2rJAFUKwfwT6CYW5/rYRSH5ZCdGphdX/c8OpLu57vL9wqL0NplvAIFl/a9s+2hxzSKcfQCSN5PJNJsMLaOimwfmQY1kLj2+euTZDURHO5jussTsGgTJWRHO8dGDb9h/nCpj4hypNspDrsJzYTqysw9MdXLn/R48lZnOIG8Fi2n8gvxL0WVMrmjArpnHCTrkvo92Mpckk32LLZpGuPW9p0H/c2u2FMOz6q5qQFIPu5CnoEFcGurW65qSW1vwFOJhKYkK7R73f7Q3ChDQY4HJsqvnG8vougOWPHgAiGnjKDPooT0WHcX571iMgZflvy8rVHk8k9GIGt022mrbvS2Hf3yBk/DOxWeWfQ/gaCW1dcnQEREzJN1mF8Siga37d23TSLqEPTL0VYU59HD+wXkGdMRRt4hAl5q276mDsjBEWzn+7jeGHhRcMuIogsZAXKyX5ZhbBNyvhDlDgs7istU36AperRaCw+t/sVfKBQkM8y3UDrtBX/9ShQtiM6N8hZ/y87YlDpCmTIe8IIv4eySZaX0T9jjDaqXOonM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261022075727099003)(10067099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?gq9p2Yf2CIh+F5OJgbM1oFmI8onuRwrfTzzJ39HkCp5RqrJA5CBAT5NCC0/W?=
 =?us-ascii?Q?yL9Ajrh/OWo1fDai0EoBlkluxZxY3+Vl7S1AxXcSkko91In8kKEH9ik1wS1b?=
 =?us-ascii?Q?/i++VT0BLEgsBY7drNuW9W5+0zpI2jH0kJri1rfCTKvxIVuHz9ghJdkdMgFD?=
 =?us-ascii?Q?4Kb5s4HSzPZHoODoEmdKp5ldEfOO7TtgR3L8TlihpRbCqwoi+8o5MNBIKthU?=
 =?us-ascii?Q?2yOXZA+uP/kLhNqo5TvbIrPcpEmL2Gq+i5IzCJJpnKVTdgXf19U5t309PN2p?=
 =?us-ascii?Q?NCYWgeoEqJ6t63y3dS+YwvDswACWpITQz6AS1H+xvmxwhvn6uA/dX7gm063v?=
 =?us-ascii?Q?NptyLaVMYdm3ZiO3KLN/WvKn12u/QnhRdHew9wSPoEx+y64IuW9DOtDjh6Zi?=
 =?us-ascii?Q?ueeWRtPzEq7L+tBo8m0sjFGvjEMPCc8OZI0QzUhZXDe6tKGgDsH2ffelXH5c?=
 =?us-ascii?Q?R9ESasowwp4KOAxvdOgdkjsf72WW0uS1K6eR34uqWVjta0wASi0ksHmf109P?=
 =?us-ascii?Q?d1oLjNZdPgmXYgNaZHTx5XlDxPJ6iY6xTLLCUhatgNA9SVzdm+Lim5Av98Bm?=
 =?us-ascii?Q?V0IuqWzeuH0zdP1sC0FYDGD2I0FGaMNBtDvwWg3OS+z5ofLVNUUUUtMd3t+q?=
 =?us-ascii?Q?z1EXWOtoaoQ8NxL4ZJe4cxQCAjqcvj+zJ3ZSEGp8tKG/bb7GsgdMDV9kJ2h0?=
 =?us-ascii?Q?l1m1I+KsEf5cmJOqkBoDFJZW4JY5MKPmkRDiwM50dyvspF9jCNJM/56NEjwp?=
 =?us-ascii?Q?hdkWdoQ88hreDIcQ8tSqfIDzls8Mp5Qf1VBXCivmxfmt77QUv1RVOsyPM/R1?=
 =?us-ascii?Q?kMNYcxnl1aG8mx/2xnWxIG1qBb03E+SK6WpUlztYuSdWZ4pFTK68nftDV0Kp?=
 =?us-ascii?Q?o+D0F7SVVQXDgEtEsuXCxiSY6iZyV1V1J+TkTRyxDKTPAf1fkooTf78HVtaX?=
 =?us-ascii?Q?U/dp2+ScJPToJC3Png1ipS8isB3fFy2Dft/XJl8htSzUZg9cboWgdsF9a87/?=
 =?us-ascii?Q?PbOJwmYDPpHFVeUOEJ9GlEVOTP34yRKxVfEHyutY5R7hBopd5RGU9wtCzkHt?=
 =?us-ascii?Q?57P6gP4HonMavJwHNZE9RhLnaFAynGiB4riQLQfd+krkV5ThaaJ/aAmXwp4C?=
 =?us-ascii?Q?0aG0LjFRP9uKakm32L8fbotVdUKa/PF8YzL/XyNB81vSyy+uqRLWiiEViD/s?=
 =?us-ascii?Q?U4M9qIzOTfSpwJw8rzynCWbTXAeQtflbIZEY6Vpyq+ryhO0isH346xYdBAZv?=
 =?us-ascii?Q?AhNkPFhJZV4c4oTsOSAyjMTs6tjk7/7Aa7s0MAMw1LUNZNaHsc4jKWUGFoKt?=
 =?us-ascii?Q?KHMwK51L5qtwq/wJehxEPDeDudUxvbpUu/Leu/rLjUGzqx8yg9RwuB6j5IIO?=
 =?us-ascii?Q?kgkjvdTmUpsPAAsz96lq88e67tGKmJIcpoXGhOEajQ1mPcTKmYaINylYLgFM?=
 =?us-ascii?Q?hYH0sSlMM4IWju+issjYdeVlnHyd96Go3hNsLvOWesyvmbXn1f/TIwhs1nV0?=
 =?us-ascii?Q?Aq0WL4II7+Ist7l2UbfQRVvanOox1g/YhdklBrcZ/s1wHUJsQX9KpZzTanHg?=
 =?us-ascii?Q?KMU1jYKBK0XtfPh6enoB03S3E94vLJEB9v4UJ0TkSSE3OAa6oVJUX/kHwpV3?=
 =?us-ascii?Q?4bNmgp9yq+26plKigXNTa9E0qgX1NuBioc6BRHY5MqUbjMU+eSKYprOh+wAe?=
 =?us-ascii?Q?xbFo8WCM2iX96z0Rsg2t2OePWi00OlUtLP+wHSxs6gd30ZfT?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6c8ae18-4a89-4951-d4fc-08df5177b37b
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 19:57:46.3950 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +yQYp1EEzQkV7G8Edjqz7EJ6MJYB4RQZbt6+qq782oPSwfHAeweJbfvd6nXR153u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999259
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looking over these tests, I'm not sure this is a sensible way
of organizing the test suite. Because amd-side CRIU
mostly just uses the existing create-foo interfaces, this is a lot
of creating things and then confirming that they're created.

Might be better organized by component so all these create,
change, list, and free interfaces can be tested individually against
each other and for all their corner cases.

David Francis

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases

Add a new test with some basic test cases to aid and verifiy the
development of amdgpu CRIU plugin and respecitve kernel interfaces.

Subtests are laid out in the increasing order of complexity.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 tests/amdgpu/amd_criu.c  | 123 +++++++++++++++++++++++++++++++++++++++
 tests/amdgpu/meson.build |   1 +
 2 files changed, 124 insertions(+)
 create mode 100644 tests/amdgpu/amd_criu.c

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
new file mode 100644
index 000000000000..453c53d9a7df
--- /dev/null
+++ b/tests/amdgpu/amd_criu.c
@@ -0,0 +1,123 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright (c) 2026 Valve Corporation
+ */
+
+#include "igt.h"
+#include "drmtest.h"
+
+#include <amdgpu.h>
+#include <amdgpu_drm.h>
+
+static void wait_checkpoint(void)
+{
+       igt_info("Waiting for checkpoint or key...\n");
+       getchar();
+}
+
+#define BUFFER_SIZE    4096
+
+#define CREATE_BO      (1 << 0)
+#define MAP_BO         (1 << 1)
+#define MMAP_BO                (1 << 2)
+#define DO_FORK                (1 << 3)
+
+static void basic(amdgpu_device_handle dev, unsigned int flags)
+{
+       amdgpu_bo_handle bo;
+       amdgpu_va_handle va;
+       uint64_t gva;
+       void *addr;
+       int ret;
+
+       if (flags & CREATE_BO) {
+               struct amdgpu_bo_alloc_request alloc =3D {
+                       .alloc_size =3D BUFFER_SIZE,
+                       .preferred_heap =3D AMDGPU_GEM_DOMAIN_GTT,
+               };
+               ret =3D amdgpu_bo_alloc(dev, &alloc, &bo);
+               igt_assert_eq(ret, 0);
+       }
+
+       if (flags & MAP_BO) {
+               ret =3D amdgpu_va_range_alloc(dev, amdgpu_gpu_va_range_gene=
ral,
+                                           BUFFER_SIZE, 0, 0, &gva, &va, 0=
);
+               igt_assert_eq(ret, 0);
+
+               ret =3D amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0,
+                                     AMDGPU_VA_OP_MAP);
+               igt_assert_eq(ret, 0);
+       }
+
+       if (flags & MMAP_BO) {
+               ret =3D amdgpu_bo_cpu_map(bo, &addr);
+               igt_assert_eq(ret, 0);
+       }
+
+       if (flags & DO_FORK) {
+               struct igt_helper_process child =3D {};
+
+               igt_fork_helper(&child)
+                       wait_checkpoint();
+
+               igt_wait_helper(&child);
+       } else {
+               wait_checkpoint();
+       }
+
+       if (flags & MMAP_BO)
+               amdgpu_bo_cpu_unmap(bo);
+
+       if (flags & MAP_BO) {
+               amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0, AMDGPU_VA_OP_UN=
MAP);
+               amdgpu_va_range_free(va);
+       }
+
+       if (flags & CREATE_BO)
+               amdgpu_bo_free(bo);
+}
+
+int igt_main()
+{
+       amdgpu_device_handle dev;
+       int fd =3D -1;
+
+       igt_fixture() {
+               uint32_t major, minor;
+               int err;
+
+               fd =3D drm_open_driver_render(DRIVER_AMDGPU);
+
+               err =3D amdgpu_device_initialize(fd, &major, &minor, &dev);
+               igt_require(err =3D=3D 0);
+       }
+
+       igt_describe("Open render node and initialize libdrm only");
+       igt_subtest("open")
+               basic(dev, 0);
+
+       igt_describe("Create one buffer object");
+       igt_subtest("one-bo")
+               basic(dev, CREATE_BO);
+
+       igt_describe("Map one buffer object");
+       igt_subtest("map-one")
+               basic(dev, CREATE_BO | MAP_BO);
+
+       igt_describe("Mmap one buffer object");
+       igt_subtest("mmap-one")
+               basic(dev, CREATE_BO | MMAP_BO);
+
+       igt_describe("Map and mmap one buffer object");
+       igt_subtest("map-and-mmap-one")
+               basic(dev, CREATE_BO | MAP_BO | MMAP_BO);
+
+       igt_describe("Map and mmap one buffer object, then fork");
+       igt_subtest("map-mmap-fork")
+               basic(dev, CREATE_BO | MAP_BO | MMAP_BO | DO_FORK);
+
+       igt_fixture() {
+               amdgpu_device_deinitialize(dev);
+               drm_close_driver(fd);
+       }
+}
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index a915cf66a268..aa8a80354898 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -12,6 +12,7 @@ if libdrm_amdgpu.found()
                          'amd_color',
                          'amd_cross_gpu_sync',
                          'amd_cp_dma_misc',
+                         'amd_criu',
                          'amd_cs_nop',
                          'amd_cursor_overlay',
                          'amd_deadlock',
--
2.56.0

