Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1CC606A69B
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C9r7kuOH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4287A10E33A;
	Mon,  7 Dec 2026 14:54:53 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012021.outbound.protection.outlook.com
 [40.93.195.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83F6D10E33A
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 14:53:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sKbUr4Dwn4L6MiqMZZFGSCcGOnA45HL8Q3mB0v0MqNvhe/LMFBUAm18Rsu3fHK5dcOtKX70P3NWQOveDx3c9QYGRsEQLBT4qCJX4cojVFNWE93tzQ71uhYdCcYuCxVj5cgy2x7vWow9trC7Q+5+9uqTxmMczSMellkY2KxL2E17gnZy2KQoUXI7ioh8Mux12QBesHykSASPLdVNWyRT4O1XMZ7+44w6x8M9ex7S44iJO4798l9NXEWS/fCuXMxs2iY4qxy8B3bs5LuA9YnE9QY+7yFP8Djsmb9r1CdxYOwmHHKkqkHJWCbUpD/9+hzXBGweghyyiBGUA0ebb0eHHQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OIrDj4bLJpLscW41IQqkKXDwzHJGjWmFmMfzxZJNE3c=;
 b=DKPgdNUmtYjEqLePITNzCyuTkvjOKVUYbfzuBVGrZzXm9k8uz32StNuWT3lbUJ77XYz1aVcgB+kMnyfSRNvBt9/WZqzHTjzmo3ApI/7MbSVKCbaRNuLGF486XtbAIVldtQPKhMzHiVy7vuZX9y//vWVxnaCvcvsiOKRrWXhorFGBInuyPulONAgb3OBzu/T2LTlkGDJ/BDhpx/gyfy2TdYIuQJ/zt87S4FTrFBgEyj75pt+p9mmc8y3gqfWcWJ1bYLKKuF+UoLTxs+bjiK4QuyjL61/cJFW8Kv7PdBwDVrl+0cYSb6dPyev1biiEYw6IIiKOGAzjfJ5rVVp0Ed6oow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OIrDj4bLJpLscW41IQqkKXDwzHJGjWmFmMfzxZJNE3c=;
 b=C9r7kuOH7mMPAETSbuQ2uU1ijcRpWqz5e1FIvCy5uZ22ymCAHi2FniO9diMKeYJq3P8SWUuzL78CdGb9gWfmlhIf83wLD0lMZHnv9SavxRABzHgKomtcPck0piSyy1PM5YdsRky8aDntEINy8prXTEfhOzIJeGM2CceTZ8ej3w4=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by IA4PR12MB897148.namprd12.prod.outlook.com
 (2603:10b6:207:141::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:53:40 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:53:40 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 06/10] tests/amd/criu: Test with more than one buffer
Thread-Topic: [PATCH i-g-t 06/10] tests/amd/criu: Test with more than one
 buffer
Thread-Index: AQHdYv3kmTtCzdG5Xk+MpCxFYy9GLLdR72i/
Date: Mon, 7 Dec 2026 14:53:40 +0000
Message-ID: <CHAPR12MB999247BFCB507958B3BDB1D8BFEF572@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-7-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-7-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T14:53:39.699Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|IA4PR12MB897148:EE_
x-ms-office365-filtering-correlation-id: 20acdf3e-7410-4079-1298-08df5471e18e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: aCUpMJQHzNU0VlJ+VspQx9APaD2cG3w4TNyhUwBWNRbgvVhR5FlmCGnRniB7lET/wVS8PKzpL3z6eIh5cy8brZUX4kGDG2oYZZynOCjk6RtL+KsJylFFsGxFFSK+TpvPsWNJmZzu2hO6meA7kqkqAyt/o6NipovPWM3W8A8Cd1fHw43ap4PLMR1+xRFXOjFTTZ35XNkgw7JhR5i5mJdqi/fCbPNgQbv4YjXZUUJ92WbwLd72OnVxaNKifOT7f69NLwUFeMhAkS++d7yks/Lq4btNwk6AAeT/jxcPx1AMCpNiMRRiDY/pfjk7iprXz8lAkDzcBvSsX9owpGJ7LDfFjWjyrQJLiYBkoe5ec5qyaUWJK0lqQ9waSo7fWOIzMlVDUlKal2ZnYj89J3j5l1i+0Wsfu6kJ5gXmY1So/ejzD7voJDp69248i+sC9jelMbhh04O2KFS+Y6ykaTVG22qHlgBJwZsthe9vBKXFuZ/QNiOxYWY2GUFJNTjcFnyq2/RfpegW81sjcgijyEtgd/7BrdMD1FRtst+RMi6V/+g0JBWVLkksG4E6Cr782npZTrubXwDNPnvd2QC9xm39ZyOVsMRSgGSlYIlGMlZ1OywgO/Jx7ua/AR/crP/yAykCDzxBe1aTKuJHIgvyXSaiuAVurGrxfK1GIXG1Q712u0lqjCVu6LAyvHY3ooWlVHhRn2dbFz0cjJLvnFwO83iWrSd5Wb0qlN3ZrWPG0+hJB79jLxc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?RvkBuUcu8s8Ijpgc+knyGAJwR3b8Ph5HHG7i80bjxsZlL3tO7UNYHqHmHz1V?=
 =?us-ascii?Q?FHPkBuj3RlVDftvJBGpQzjUlxoqtuEtHm/c3r26cyVUws5uV227I9E2fuWhd?=
 =?us-ascii?Q?X/qt7UhSHODD0GH8cheSm5a0eFf4qMi2Skddq/DZnMTCgLiAA5vR08CFXwTv?=
 =?us-ascii?Q?BblUBUX7TJ8KkA4TR69YOUFQKDFDiUq3H34+CmfilwG3ASk0cp68ORWJbbSG?=
 =?us-ascii?Q?AsHgGAJFSjSCpmKXBjvenKrsRqIQctD4zgQ0wzJCxI7Y+ZIcMNF4hyVbMzL+?=
 =?us-ascii?Q?KxYS07l0l89f7dnHsuEgtuOzBpierbSU4Pzh1jhcVNiUoPR3RzOHpT5Rdr48?=
 =?us-ascii?Q?RgCggW2aHc+EnBPxnd8PpgFGubVH8IaZhN28xzqEhPz2xqGYEQYPBOY6nvDM?=
 =?us-ascii?Q?U5fkBhWsfxyaMwX43HpaoCDhs/tRDi9K47gBHssSHcfTNd+IXAb55LT1v4TL?=
 =?us-ascii?Q?URHPgDXkb3bojXkBW6ws83677Usp/8gorP73MpHlzscGZtch0J+RLa7F53PN?=
 =?us-ascii?Q?BN8xIgU5ddhRM48QZ33tvLRZJCmQ6G1dRp0O2mfIe+HchilCu26FcEd1HFoa?=
 =?us-ascii?Q?KFph9sYBtdHbka+yU/xXojnhS7CCDLSUox3s2jCo0bTIOoJnhzKQM4xH5MtW?=
 =?us-ascii?Q?0EPvKF8rFyf8fIp0RuIhvGCP4QTC0oYqWlEnXoelGAWkGIzMTFggiaK+s/7V?=
 =?us-ascii?Q?0g16vdNmQaIAQevuOGA6fXtQ60e0kQEKtkloyWHkLkTIRC0ZmkIpYc1yfWI2?=
 =?us-ascii?Q?Bm/538XfvuqDUh7Og/9qkEKM/L39BsFnBrr2/j4Zjtb7yovYRl5CsJgCRBSj?=
 =?us-ascii?Q?I6aRNz6j4iKO6X8FX312a5FbIexd+NXqdKFk/JuKGr0xe7i/uJUOD4qHvlhr?=
 =?us-ascii?Q?mTMKtC4/+CFOscAZY63quWJbQLDM2KlHTbuInB1GJPXDbsCnWW2uz+eQbu6q?=
 =?us-ascii?Q?C9O6VtqiWcTx9TyP01wZrx1fc2i3ohM7YKAjr8nYMbpjpCNZjlSsyL6FhkPd?=
 =?us-ascii?Q?zS1+WdaJpzB9Mu274PJxCAXFekvVAZYTimE0vLXrf5k5ZwqI/YQeL+9/WhqN?=
 =?us-ascii?Q?rHhoWpmNZcTmYb5QZv8QciGwhManKXqglSrXdKYQUVQVyqy6VUAfqk3ygaUL?=
 =?us-ascii?Q?fBFlq2Uqwj2eKnxVkw/JsD8n6EMp934t6wYEbsxNh/QB5AXJ+c+8nT2k3s+O?=
 =?us-ascii?Q?K+XffLF8dANGNkq4t0ui3GDvgvMN593cwdyb7pZYx/YQUjdAlj/Vd9C8yd4M?=
 =?us-ascii?Q?qi/hA8OXWEBV7Se3cPJ/lRfwokQC/sTyDxz74wqVvV+tjIMlsN5p/ahrMZCk?=
 =?us-ascii?Q?vmHaM2rpIRtPy22BYxoQT46LR3CiaeOV9Ww/cPs4RHUE578gklHTaro49G2D?=
 =?us-ascii?Q?9lUgIjytC5FfzJbuuWIAZE1NzI1lYwFC0+2YgCKYYXkwGmcHNVjzVIzxeRXV?=
 =?us-ascii?Q?2wDZCB30KjsjG0HJkZR/YM/caU3/sF9BnzfEMKx1iyjtMyZnk2Jfz+4z+xHu?=
 =?us-ascii?Q?sfBB2QpEsJENheOfVxOJ7140oLMNZZ6qcFNRor5BRI8CPM5OHe10lbpYxuwR?=
 =?us-ascii?Q?jx+aS1/pzfAcH+0XKXIR0kzvrMpqzeqwNWveG3XB36WsoycLe4Wsg7DQwoZl?=
 =?us-ascii?Q?MpXpOTkOW3BFMHtSy8AvxM7fab3KhctlMAPdAaWZDi72GgfvJASozKvp+eOa?=
 =?us-ascii?Q?9nq/1JmKieaTI2r20emI46ntmtdhh7sfjQ4h9VAnyxNVRiV8?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20acdf3e-7410-4079-1298-08df5471e18e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 14:53:40.1522 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yecGz5sq4SS64N2jTFejSYxGmnCESo8UWKVkV7TrhEQiC7H69xItnUHT/mdLCh2Z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB897148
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

Makes sense to me

Patch is
Reviewed-by: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 06/10] tests/amd/criu: Test with more than one buffer

Add a subtest which creates and maps multiple buffer objects.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 tests/amdgpu/amd_criu.c | 62 ++++++++++++++++++++++++++++-------------
 1 file changed, 42 insertions(+), 20 deletions(-)

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
index 453c53d9a7df..c37ab9c4758b 100644
--- a/tests/amdgpu/amd_criu.c
+++ b/tests/amdgpu/amd_criu.c
@@ -21,37 +21,48 @@ static void wait_checkpoint(void)
 #define MAP_BO         (1 << 1)
 #define MMAP_BO                (1 << 2)
 #define DO_FORK                (1 << 3)
+#define MULTI_BO       (1 << 4)

 static void basic(amdgpu_device_handle dev, unsigned int flags)
 {
-       amdgpu_bo_handle bo;
-       amdgpu_va_handle va;
-       uint64_t gva;
+       const int num_bos =3D (flags & MULTI_BO) ? 10 : 1;
+       amdgpu_bo_handle bo[10];
+       amdgpu_va_handle va[10];
+       uint64_t gva[10];
        void *addr;
-       int ret;
+       int i, ret;

        if (flags & CREATE_BO) {
                struct amdgpu_bo_alloc_request alloc =3D {
                        .alloc_size =3D BUFFER_SIZE,
                        .preferred_heap =3D AMDGPU_GEM_DOMAIN_GTT,
                };
-               ret =3D amdgpu_bo_alloc(dev, &alloc, &bo);
-               igt_assert_eq(ret, 0);
+
+               for (i =3D 0; i < num_bos; i++) {
+                       ret =3D amdgpu_bo_alloc(dev, &alloc, &bo[i]);
+                       igt_assert_eq(ret, 0);
+               }
        }

        if (flags & MAP_BO) {
-               ret =3D amdgpu_va_range_alloc(dev, amdgpu_gpu_va_range_gene=
ral,
-                                           BUFFER_SIZE, 0, 0, &gva, &va, 0=
);
-               igt_assert_eq(ret, 0);
+               for (i =3D 0; i < num_bos; i++) {
+                       ret =3D amdgpu_va_range_alloc(dev,
+                                                   amdgpu_gpu_va_range_gen=
eral,
+                                                   BUFFER_SIZE, 0, 0, &gva=
[i],
+                                                   &va[i], 0);
+                       igt_assert_eq(ret, 0);

-               ret =3D amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0,
-                                     AMDGPU_VA_OP_MAP);
-               igt_assert_eq(ret, 0);
+                       ret =3D amdgpu_bo_va_op(bo[i], 0, BUFFER_SIZE, gva[=
i], 0,
+                                             AMDGPU_VA_OP_MAP);
+                       igt_assert_eq(ret, 0);
+               }
        }

        if (flags & MMAP_BO) {
-               ret =3D amdgpu_bo_cpu_map(bo, &addr);
-               igt_assert_eq(ret, 0);
+               for (i =3D 0; i < num_bos; i++) {
+                       ret =3D amdgpu_bo_cpu_map(bo[i], &addr);
+                       igt_assert_eq(ret, 0);
+               }
        }

        if (flags & DO_FORK) {
@@ -65,16 +76,23 @@ static void basic(amdgpu_device_handle dev, unsigned in=
t flags)
                wait_checkpoint();
        }

-       if (flags & MMAP_BO)
-               amdgpu_bo_cpu_unmap(bo);
+       if (flags & MMAP_BO) {
+               for (i =3D 0; i < num_bos; i++)
+                       amdgpu_bo_cpu_unmap(bo[i]);
+       }

        if (flags & MAP_BO) {
-               amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0, AMDGPU_VA_OP_UN=
MAP);
-               amdgpu_va_range_free(va);
+               for (i =3D 0; i < num_bos; i++) {
+                       amdgpu_bo_va_op(bo[i], 0, BUFFER_SIZE, gva[i], 0,
+                                       AMDGPU_VA_OP_UNMAP);
+                       amdgpu_va_range_free(va[i]);
+               }
        }

-       if (flags & CREATE_BO)
-               amdgpu_bo_free(bo);
+       if (flags & CREATE_BO) {
+               for (i =3D 0; i < num_bos; i++)
+                       amdgpu_bo_free(bo[i]);
+       }
 }

 int igt_main()
@@ -112,6 +130,10 @@ int igt_main()
        igt_subtest("map-and-mmap-one")
                basic(dev, CREATE_BO | MAP_BO | MMAP_BO);

+       igt_describe("Map and mmap multiple buffer objects");
+       igt_subtest("map-and-mmap-multiple")
+               basic(dev, CREATE_BO | MAP_BO | MMAP_BO | MULTI_BO);
+
        igt_describe("Map and mmap one buffer object, then fork");
        igt_subtest("map-mmap-fork")
                basic(dev, CREATE_BO | MAP_BO | MMAP_BO | DO_FORK);
--
2.56.0

