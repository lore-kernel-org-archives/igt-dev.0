Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0898E606A692
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=owdj829O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A625B10F3F7;
	Mon,  7 Dec 2026 15:20:06 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011004.outbound.protection.outlook.com [52.101.52.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3881710EF8F
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 15:19:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=igDb/tZ6qfsDlxlkfmd+vOK+gguoR/FxsEeF0EBwdJIIK69uOxrOv0xyU+xLvopar+oePf/rJZGPUJYS0okMI2eedixvI6nDKoP+MYY2EI1tbj/6NF1u527FQI9Rah7mCinUWsWkS+AoI/acufuMQfSh/VCf1jBqHhZqP72GeFtV1ZX5PxM/R53p0OzI5JboylVJhn0LOCD4QwXi186/v6It2WyRb/5L9m4ohgtq0MWzyyP2GGIGv/CaLX0lpaia8+G+uJif864nVMao34x9CFsOguP/+UWosh1oSqDj4GdKIzLtd5xL1FTLa49N9nGAnb43B6CoKDNRnsFjFBppBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5eKN5PdpD7IKPTq0zDcFENpWkWSd8L1djJ14IWzKguM=;
 b=DHT/+twa3g56DcMQW9NvuqFSZI5gm5zLfAvZHxN7lLkme9sqhBFmIPd52n5x6vUn/bZClyZlYQVdzR0K20rUFu3q1eoMsiULMGMgZzwUO9M2h3Mcls5c0+jNHZy9JCf6KswiGU7UMtf96KPhGjklK6YmWZW1b+1WexTCWNOcHvSuU/fpQKJkMdtSMxMirQXLWU5Js6bxB7lhVE2/w/A3egPxvFm1BbiGZu4Ivd8Dhfji69OeHOGQuNziTxx9DgfsyHoIq+nXsHtszOVRLW2ELt1jtWEMaojk0Hwx/Q6YdFH6FpxUx6aOI0pAtVaz92JrdMDz7HpDlECu89BjKmyZoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5eKN5PdpD7IKPTq0zDcFENpWkWSd8L1djJ14IWzKguM=;
 b=owdj829Ogl2tsmBiIkplthQYdBh06O1aomeV5/aXDRxF39s9jAY9o3aKlsdvPfZr5oA5Vf1wnn1Dbo5DBuhW2GxKshzETsHQvo0stt9qwLjFfoQruGiKRNqQCuPrPxUcvp4TqBZhalHm6M9DsAaArLs76ZAoNDla2C3rGVgRjIc=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by PH8PR12MB7256.namprd12.prod.outlook.com
 (2603:10b6:510:223::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:18:54 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:18:51 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test
Thread-Topic: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test
Thread-Index: AQHdYv3se/nw0Spl4UqRUUdQ1Hcn0LdR9nQQ
Date: Mon, 7 Dec 2026 15:18:51 +0000
Message-ID: <CHAPR12MB9992477F53434773613014595FEF572@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-10-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-10-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T15:18:51.600Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|PH8PR12MB7256:EE_
x-ms-office365-filtering-correlation-id: 0160d99c-87a6-47ab-1010-08df5475669e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|38070700021|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003;
x-microsoft-antispam-message-info: l6Ejkz1hT7Kg3PK72HoE4mS/fUQ9F3DdAeFBRJPYfDCPUL9fLrFCYu9ghB9PMt6dxU/vpQM+NmdXYvEUa8ZvLTs/90ZzdIXMLsg0zky+BYT060AUeLQk+XpH0ONFEdFR1YvyT1xkfeJcKUqX58eqykS2bVdxGt9zdQmqiNlq+Ur4Z+9RVqclS94Nl6z1Ro3IZ88cxMJoJAFiCFY3kd1zw0rwrDoz64egoGaa0Ep3FeWOXH/tVcw69XMM0xc5tZQLbJQ/rWUAJLVEiznCWtf4goVknc7PTOxSZibaIIXJE3f5/aJcQ/+dJaTff2f8aiKh8r+DvYBMRJtWN6BUwiVXlgC+6My2+UhKjM4lR9cMFhPcpxX214YTzg4j2+iczMTw1L+jDKG9n2ya47XvmBKyD6LLJZsvE9mPioEhVllEnPERXrynm6df3XKc2vL/Vz9UCviFqWoxjOIAsMC+T/9nyQ+NM1UUHPiFQ87HiB4XEzBITr0Iy98c2xgdPKctmWKQgUDkgB0Jd0RffrnTCd4mhlyWOZRF1RUwYUrToWd6g4FIaJeGm80AVemrvORTqaFXFUrzKAo/exiQ+XomCpIXGoeeOD47FpQemgRmS1FHucU/kngPDAbewE7hnQRac20HkA2bg3mP2Dw+mK8z6P13U03x1Ea8pU0KgqhbJ76PJKhAcGpRm9clLnpBFGnrsxwgkGXQDMlD1QqqtNtKG9URRCxTljt1cHxLBvCAmh81bZM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6h6LRpzJfYFnPYWVrntQgvwelmxHy1/dSTK2qaomoB2Utj4auG8BaZdGBBXk?=
 =?us-ascii?Q?D4fa7jiQEGDF/KfXpmEiYPKn1BcEWpGqc0DiT4EoSGpu5es5gh+Qas1Z5rds?=
 =?us-ascii?Q?CJc6ehoKfBaPp/rGfsYy6A4Z/icStX5Oi3aM3ho9sqJTx5qPXshiSuNxZ1Zo?=
 =?us-ascii?Q?4stxzBbGt11aEi6rZQOb6qbqYxRMYd7gpK/TNLssG6kXvb6mwMrp53gCeYjv?=
 =?us-ascii?Q?pfREnQQqao74MlfpkaG+T5FRdulWIxmR+oC/qEzcl15xp+xFvTVTbwzzDYhK?=
 =?us-ascii?Q?uerC6jh8N3n/juioJtF3O6hC4L/ibArGhMazE9gyDMdRHiVcR9nbi2300dWv?=
 =?us-ascii?Q?9PioCOrwhH6B+gtLUIi2beC2R3RB1dtgR+LnGH7k/oVSrwibA2YfUZwDZRim?=
 =?us-ascii?Q?zt3rklj7j7bA24QVaP4HYvyC83QKRyC0s6uEkmUixioANZNnOzOPLtZjM3N/?=
 =?us-ascii?Q?+jVQWz60jEEl0goqBy+KKWj485CK12F3SatjfSmP+6KJgLrRYYNTNRuEQJxW?=
 =?us-ascii?Q?n8fAt/JRYv6uWPqgyEzhMvpHTZqGUFRUAoBwZxhwJ6oX2RuufmKvEQkvznUG?=
 =?us-ascii?Q?/vQ1EorMgTG5MmEd1jaP0Nx+03DE7XAEEZ1NQzUEokqnPgmZwOHbSuBBCUbS?=
 =?us-ascii?Q?RCOod4QZzmMuw2+p6VVPSYz3vnC6nSkaKKLT5zthFuDjGCJhBcaV8m1lYaj9?=
 =?us-ascii?Q?kH5b1r+s/ceICGfVkHOnxBTp0bi824QQ3MDSx+CK366SNC36a89o9FjeWgSt?=
 =?us-ascii?Q?LRHQ8rWg4i4G0HGJknedUePPRHR250ZzIZ7bsv/p71h6l80rdDKpmprnhHCt?=
 =?us-ascii?Q?NC/9lsolUOp8fiH4wv+0vQR1rYpwtS5ZdQE/zdwaBoLiYxJ39B0nk4kixyj/?=
 =?us-ascii?Q?Dz7m1mmxXe2k8wnYLHyij/EYzvIkl/MzJtW+rfAFWHiZW5vzglujuvPkdf/p?=
 =?us-ascii?Q?Ee2L9yhW3IUVTfbzxReuBYh/pHIwwHxQWgM/C4Lp2MnBJCrHvYJPXqI/exNV?=
 =?us-ascii?Q?qS3TKz0HeJ0+Aqf/JbHKC5bWbrQsNrnVUvgI/M4ka2KMcJls75bgjHB7qkNg?=
 =?us-ascii?Q?J2S28NNGrEzB1ONgp9hzLgcwu8d7yMgGtu1I5XS7xyf14oiKm0f9EdHerAkI?=
 =?us-ascii?Q?mTuFOSSP+C9x2PGry3qelsg2DIxSj818xVh033BG1HeGrv2lAnDafwv02IbQ?=
 =?us-ascii?Q?5pCj3ICShC2IzWGVDdmZ/P0BaJMl3PvzoPhZjmfglpV8LyuHTu/nKuH7Yzm3?=
 =?us-ascii?Q?cCkzsjToSi6NFi+g8INcMRA6QCLSxnGrQGhsygL5rldWjGve3tZ3q/D0VamU?=
 =?us-ascii?Q?QSnvgfyE59kTBgZnMjkzbZ4IwC6sranANKPMXBca9P/Ov8r6TcukYRjtiWcm?=
 =?us-ascii?Q?1Is9t5LyVOD8QpaLnMV0a8KonVyrmNLG+wLTMaFIKl7rKMDDtFVntnbOKODX?=
 =?us-ascii?Q?xwGr6kAxaCzlNF05A/+UGfjl0Wd2ZTKxQ3AXTC0nfSIOyuVoxm9dgKEKVTfJ?=
 =?us-ascii?Q?dceg7N2bIdg3fTz40vMhD6T54ujHgiIHLT/k7sDUjA32YkNFRnHqcxHiS7HG?=
 =?us-ascii?Q?J9BWNYpBoxtqFbjOEvRMdD5vzCzskVBcFqCLw314gyDUvnHNOw6XLGMuYil/?=
 =?us-ascii?Q?17s3WK6BV4v9P5MipCdHHXpRKvJgNj0OY2GEZF4JXemHIQuj26Ci3LfdtRYp?=
 =?us-ascii?Q?XUuLI7a8nKRHLQWjqZ3vRuXptOUxTxLOwMPh4xRr2ODaClCZ?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0160d99c-87a6-47ab-1010-08df5475669e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:18:51.9364 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wpuj4B3hd3Dbap0sKY1ebWNXgqNkFqiOFuazsAMu4I3ctyhFiMi7C3tnQ2Mye4Jh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7256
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

>+       const unsigned int timeout =3D 10;
Could this be moved to a define outside the function
for better visibility?

Thanks,
David Francis

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test

Add a test which checks whether a client which is constantly submitting
no-op jobs can be checkpointed and restored undisturbed.

Contrary to previous tests it requires the checkpointing to be started
within a ten second window from executing the test.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 tests/amdgpu/amd_criu.c | 57 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
index 5596b7dac4fa..490661dd4f22 100644
--- a/tests/amdgpu/amd_criu.c
+++ b/tests/amdgpu/amd_criu.c
@@ -220,6 +220,59 @@ static void context_rename(amdgpu_device_handle dev)
        igt_assert_eq(ret, 0);
 }

+static void busy_client(amdgpu_device_handle dev)
+{
+       struct amdgpu_cs_fence fence_status =3D {
+               .ip_type =3D AMDGPU_HW_IP_DMA,
+       };
+       struct amdgpu_cs_ib_info ib =3D {};
+       struct amdgpu_cs_request cs =3D {};
+       const unsigned int timeout =3D 10;
+       amdgpu_context_handle context;
+       amdgpu_bo_handle ib_handle;
+       amdgpu_va_handle va_handle;
+       uint32_t *ib_cpu, expired;
+       uint64_t ib_mc;
+       int ret;
+
+       ret =3D amdgpu_cs_ctx_create(dev, &context);
+       igt_assert_eq(ret, 0);
+       fence_status.context =3D context;
+
+       ret =3D amdgpu_bo_alloc_and_map(dev, 4096, 4096,
+                                     AMDGPU_GEM_DOMAIN_GTT,
+                                     AMDGPU_GEM_CREATE_VM_ALWAYS_VALID,
+                                     &ib_handle, (void **)&ib_cpu,
+                                     &ib_mc, &va_handle);
+       igt_assert_eq(ret, 0);
+
+       *ib_cpu =3D SDMA_NOP;
+
+       ib.ib_mc_address =3D ib_mc;
+       ib.size =3D 1;
+
+       cs.ip_type =3D AMDGPU_HW_IP_DMA;
+       cs.number_of_ibs =3D 1;
+       cs.ibs =3D &ib;
+
+       igt_info("Start checkpointing within %u seconds...\n", timeout);
+       igt_until_timeout(timeout) {
+               ret =3D amdgpu_cs_submit(context, 0, &cs, 1);
+               igt_assert_eq(ret, 0);
+               fence_status.fence =3D cs.seq_no;
+       }
+
+       ret =3D amdgpu_cs_query_fence_status(&fence_status,
+                                          AMDGPU_TIMEOUT_INFINITE, 0,
+                                          &expired);
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(expired, 1);
+
+       ret =3D amdgpu_cs_ctx_free(context);
+       igt_assert_eq(ret, 0);
+
+       amdgpu_bo_unmap_and_free(ib_handle, va_handle, ib_mc, 4096);
+}

 int igt_main()
 {
@@ -284,6 +337,10 @@ int igt_main()
        igt_subtest("context-rename")
                context_rename(dev);

+       igt_describe("Busy client test");
+       igt_subtest("busy-client")
+               busy_client(dev);
+
        igt_fixture() {
                amdgpu_device_deinitialize(dev);
                drm_close_driver(fd);
--
2.56.0

