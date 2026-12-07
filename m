Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAA9606A330
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=whaL4Q3N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46B7310EBD3;
	Mon,  7 Dec 2026 15:16:04 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013065.outbound.protection.outlook.com
 [40.93.201.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF0AE10EBD3
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 15:14:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zOn2R2aBakiZ4ne6NzFJqxROp5aeDEGeWd0fqPeOotrWSTRpXhb1hNGvJHIjf4I6BWuHyVwDuG+VSgfML1zE2YOuEVJurQroE795onxMEzhegh3aY9WY7+4PmyyhUbJT06j4oHHrMgyT/114czL0ammKmKNVddgpgdMcKdOk5+pb7JMIdh9Z8m+lhfMxb+GN3Jj43VGeW3wELLwt8VlOrLRDv+bECnz1RJjaQ9h2gxgKKDWykiqxDEc+EdG9DCWc/+jZPpKmNUX1uNMRFPQ0ovi79aqVBJ3eirDSIjSwXwo1t8vhvK5KgRa+MMOd04vxtu1FonHm+mFnfrqSP+TkxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3NUknrBRn2FIPqZyimBwT0Y6i0I04DFTER4qwvK406k=;
 b=SBNG+Tb1ZRE+vsO9vzeRcIOoy8X1ix4V1t3keJqX75jyV+CabAXIMSSEhWBYzIvV/+MQuTVJvZdpHbPkN/7sjXBWNAtbkkB8aWk+9mlyu5yR3TtRir8lIELiTrh4Ewa5Ndesd1M9TrmJHAUjhlNIqC55EH4WSTgV3c2exux+XCQybyN8nGWEaff+7D37FGKnGZ5KzrCTD+yrIwrsyp5FLBEc2Qtt44XGK9z0OvXBPVThKtqv1wSl5WzdU7CPyEK0p/Vxojl+SxGzSniByU5GGGewAfG/9kHxOTMNx96cNaEluzuqcI8rWQXaTUCUlFfDawuWFJKmk29Uqp7hrig3LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3NUknrBRn2FIPqZyimBwT0Y6i0I04DFTER4qwvK406k=;
 b=whaL4Q3NKLz8m30pt4vY6Tf0rhrhGUKAdYQv7rEXjY7Mk7u+vXNbSQMS9/0/Odwn+1ldQVCIUnwajTEgboWQe4KqzGAW+ZenDOubYMW+4H+ABeaxqXHSuGzfW9sF+QnztErPPBmoyfjckvx2Fbx/xYXrYKnLHkS7DBInno2ZUCA=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by MN2PR12MB4421.namprd12.prod.outlook.com
 (2603:10b6:208:26c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:14:53 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:14:53 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 08/10] tests/amd/criu: Add context handling tests
Thread-Topic: [PATCH i-g-t 08/10] tests/amd/criu: Add context handling tests
Thread-Index: AQHdYv3kuCabfVxl6kGarYqfcbiLGbdR9V2g
Date: Mon, 7 Dec 2026 15:14:53 +0000
Message-ID: <CHAPR12MB999247773B6D15FCED77E14FC8EF572@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-9-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-9-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T15:14:53.384Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|MN2PR12MB4421:EE_
x-ms-office365-filtering-correlation-id: 579b46ad-7a4a-4395-bc09-08df5474d8a5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|261009221227099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: mnVZ5VdwHrNlIbLDwfMAZQ8WpSQshBC8es3Xk1z7BxpXBWiHStpNk1rjxSE7ZG+FrYv/Vyi3cDSM8SqdJDa3ahS0mTWuC/blOj/lL5carohyCoz6q0XseVk8TiHDZ+DVXv6jYTmypOLaN78hmqK2U4exiCQTfV6FAXQjnNYPa2GAM8kVIHTzqjjS/2KwXxJxYgiM7TJTqJV+NC6idX+95VmeaYNyFYGrtJlnyU4dqnDMYWVLbC47YyX3HzmTgzgsL/41z3165D5Edb0DAiok09AgrFvo7gzQDnWcBrOOZ622LTaO1y0OyVOsQ5bF+lBybEpPk8kvSBP/oQalI8QO7jThqqi02w+xn5EJ502uxAk7gS93Rlwjnw2igmrTX73Mnql0xDBDt6AHX6HlWcHDhhZPu9UB7w8WJPz5DVY98HGs0Dv9ZDm4VbXooPM2PyEtJvaAv3mv0hBItiAYEFDtdUrmwxeDcnulKkAYtPPpXggIWiSsV52pjlM6p5Buv11aQsB5UT36W1mDdRqWdjCyXcI8kQQO/jR5L9y7gxzj1hI1h49b/jZ3VfbsH32zvDlxpkCWjlJhHtsEfMqBxfUQuYctVf6KMXhMLBAUF921/SCBXn7b18bdPUvTMDP1Ms18Xilg4JM3JAkN2h8NhYuilCHiQfDZoc56YGSRbvAFdvAncDvhi7Rt0LlZOixLJqmbWD3XF8HGo7WFSGq6zJYj4Q5XPuwo70zQU6uRsCYo52Y=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?53x5RPY7lABq90zdDvDoy2waT2i2FS8j1qMDNWd5h3kOmDLxPMKbtIGgLhsT?=
 =?us-ascii?Q?YT2T1abIERld62mGSWsaCKtRymeiGtP4o5d/COVu+GxCRVtbvmibUBD/WipY?=
 =?us-ascii?Q?RSRx/5e23nqas/XT/V+Z1aKuq3XKu8HFLUpSb/A3bcamU+4CKwMtY6U/Dkqu?=
 =?us-ascii?Q?CZrtT8rQExOauYW3oFVHonTmpqB4OmpClo/sI7nnX1AN6qk4gbQD53Zh5Zz7?=
 =?us-ascii?Q?X9BX0TPRDrdm+Uc3AefcqanY/Fk0PW36ltDY5EWVp2fAc4DYQLA3EZ+qIlWl?=
 =?us-ascii?Q?FeX0zoOmEo3xTRsi76bmPQyoJk4frnz4ZTaTd3tPDOXnMxmL+M3YHH2AZ0Wk?=
 =?us-ascii?Q?FKbQ/XozBLayYGqyMltnRrH672XaevVttk4FwA/+vuaf1/O0X/h4mz4g97T2?=
 =?us-ascii?Q?0Z1oxtwFoQIxIlSWN8IgMuKJm6NsDU1WTPzHhFxQDAO1ozNc7F6b22y2GkYb?=
 =?us-ascii?Q?XXEoO0qcU44cKRBsYnIJDylOZusMbYR/4aCbsvp5aYgurT8p4oXahpLgkHwu?=
 =?us-ascii?Q?vwwomC+35GFWU5Js3g1okmRzm7fz9E11ZZQn3ZsDmQpPNcA1G0UROVRlbVNn?=
 =?us-ascii?Q?rjr1zpF7M76VnXpfH/QdBrV3hT1p9atVfQ7ZIYt9Sj8iI0zWL7quYnRTiEoe?=
 =?us-ascii?Q?14gkarAze77xO6OA7AFlfRekE7ke0GqjX8LOKb0GW1ahynNAfYsIDvppRFZV?=
 =?us-ascii?Q?x9rCqz44nwOkT44I1uMdKaVWpxg2l1LTJIdT/i8y7GrCpJxniY8srX2SAIX2?=
 =?us-ascii?Q?bWa7phQrZV2W0PyTX/O1/FKjOOTEPqDR8QOOj+mIR04fNxOtrzr+C4ibbWTh?=
 =?us-ascii?Q?JJj1RGBe7zfJUzGtcKFFylGBP/td6pB8o56Ot1QbS1VE6W/hMQhOsMiPlKtK?=
 =?us-ascii?Q?8dTPBfr4QmmLTE+C2jS05lNMIxceqdXv3leC0Xu4ojv2N3BiNrpGCf4/n3zh?=
 =?us-ascii?Q?dgDyn1Xy295U152s3E80r77FUhtsyex9nWLPdFHJ9+Ho4VMag/MAk0A3M9Fu?=
 =?us-ascii?Q?MDyHEgNRjhdJYohdyOuv5hhalBIIuuC7/E2SUoHb8J2yHGedLLG+pJasveq1?=
 =?us-ascii?Q?/quYAoO0y9RiKyJFoJVUt454jE8weP0iqfCiAE006tNxC6TIIQZWhD78izOu?=
 =?us-ascii?Q?sdT6NutHXV5xiJYUAko/RbnCeKasVYoUkZJYAYQutAgy95G/UkXSUGYZMu3k?=
 =?us-ascii?Q?P3Yv6hpSTvVkXgqAm/LyDlttXbsHy2Oa0MH4RmNgCgarSl9cHBdVGSmce+zh?=
 =?us-ascii?Q?+k5Xg8fY1+/g+cQHPBZHiLLtSzpPJdb4bo228BoaTPxkc7nCcnfhLjtkOvuG?=
 =?us-ascii?Q?J92wARaeXHxHG6nvBX7FOuP8TVBGcAUgobdqnzcm24D8gYNkCMr6ht7Hwx3f?=
 =?us-ascii?Q?KBCeNk/b5nr3P+HilUSRfnbvGcitCIB/FBpbeE5p1BCYRuP0SvPqTStSC8kp?=
 =?us-ascii?Q?rO3DmncpgEUfdeigkwsxcK8EhZ4yqrT+AQVwvr38varkrVzjIpyOK6noGccd?=
 =?us-ascii?Q?a0P7U+qy35memougxWmfZqfXnQt5LQp31wSG0qNiw0jqImNOlXN/4ON9arpm?=
 =?us-ascii?Q?nnV5ynsE9q74Zl4EzpRCxbf79MaiDRZ3rtPbWlj+aj8qrFBDFqWjk1eTaxX9?=
 =?us-ascii?Q?elDfPrvt3AK3X92z/zlaJWOuzmhE7wCUI24PaFovNbjDWugiD5VeMM01GKy2?=
 =?us-ascii?Q?CoQUmFmNrGbgbUPmJ1mW8sAzSAyBvPpjKCPLkKWVP+xiWTeE?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 579b46ad-7a4a-4395-bc09-08df5474d8a5
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:14:53.7229 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x/aLjHNJo74RPer8XJboYtW6Np0iC4ejg0QNLLa60zBVOTCxMrbN1EbYhoHzC3N1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4421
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

I like this pattern for the rename test

Patch is
Reviewed-by: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 08/10] tests/amd/criu: Add context handling tests

Add subtests which verify non-default contexts can be created and
restored.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 tests/amdgpu/amd_criu.c | 61 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 55 insertions(+), 6 deletions(-)

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
index c9e3f2592c92..5596b7dac4fa 100644
--- a/tests/amdgpu/amd_criu.c
+++ b/tests/amdgpu/amd_criu.c
@@ -28,10 +28,12 @@ static void wait_checkpoint(void)
 #define TEST_USERPTR   (1 << 5)
 #define POST_TOUCH     (1 << 6)
 #define POST_SUBMIT    (1 << 7)
+#define TEST_CONTEXT   (1 << 8)

 static void basic(amdgpu_device_handle dev, unsigned int flags)
 {
        const int num_bos =3D (flags & MULTI_BO) ? 10 : 1;
+       amdgpu_context_handle context;
        amdgpu_bo_handle bo[10];
        amdgpu_va_handle va[10];
        void *userptr[10];
@@ -86,6 +88,11 @@ static void basic(amdgpu_device_handle dev, unsigned int=
 flags)
                }
        }

+       if (flags & TEST_CONTEXT) {
+               ret =3D amdgpu_cs_ctx_create(dev, &context);
+               igt_assert_eq(ret, 0);
+       }
+
        if (flags & DO_FORK) {
                struct igt_helper_process child =3D {};

@@ -114,7 +121,6 @@ static void basic(amdgpu_device_handle dev, unsigned in=
t flags)
        if (flags & POST_SUBMIT) {
                struct amdgpu_cs_ib_info ib =3D {};
                struct amdgpu_cs_request cs =3D {};
-               amdgpu_context_handle context;
                amdgpu_bo_list_handle bo_list;
                amdgpu_bo_handle handles[num_bos + 1];
                amdgpu_bo_handle ib_handle;
@@ -122,8 +128,10 @@ static void basic(amdgpu_device_handle dev, unsigned i=
nt flags)
                uint32_t *ib_cpu;
                uint64_t ib_mc;

-               ret =3D amdgpu_cs_ctx_create(dev, &context);
-               igt_assert_eq(ret, 0);
+               if (!(flags & TEST_CONTEXT)) {
+                       ret =3D amdgpu_cs_ctx_create(dev, &context);
+                       igt_assert_eq(ret, 0);
+               }

                ret =3D amdgpu_bo_alloc_and_map(dev, 4096, 4096,
                                              AMDGPU_GEM_DOMAIN_GTT, 0,
@@ -156,9 +164,6 @@ static void basic(amdgpu_device_handle dev, unsigned in=
t flags)

                ret =3D amdgpu_bo_list_destroy(bo_list);
                igt_assert_eq(ret, 0);
-
-               ret =3D amdgpu_cs_ctx_free(context);
-               igt_assert_eq(ret, 0);
        }

        if (flags & MMAP_BO) {
@@ -182,8 +187,40 @@ static void basic(amdgpu_device_handle dev, unsigned i=
nt flags)
                                free(userptr[i]);
                }
        }
+
+       if (flags & (TEST_CONTEXT | POST_SUBMIT)) {
+               ret =3D amdgpu_cs_ctx_free(context);
+               igt_assert_eq(ret, 0);
+       }
 }

+static void context_rename(amdgpu_device_handle dev)
+{
+       amdgpu_context_handle context[3];
+       int ret;
+
+       ret =3D amdgpu_cs_ctx_create(dev, &context[0]);
+       igt_assert_eq(ret, 0);
+
+       ret =3D amdgpu_cs_ctx_create(dev, &context[1]);
+       igt_assert_eq(ret, 0);
+
+       ret =3D amdgpu_cs_ctx_create(dev, &context[2]);
+       igt_assert_eq(ret, 0);
+
+       ret =3D amdgpu_cs_ctx_free(context[1]);
+       igt_assert_eq(ret, 0);
+
+       wait_checkpoint();
+
+       ret =3D amdgpu_cs_ctx_free(context[0]);
+       igt_assert_eq(ret, 0);
+
+       ret =3D amdgpu_cs_ctx_free(context[2]);
+       igt_assert_eq(ret, 0);
+}
+
+
 int igt_main()
 {
        amdgpu_device_handle dev;
@@ -207,6 +244,14 @@ int igt_main()
        igt_subtest("one-bo")
                basic(dev, CREATE_BO);

+       igt_describe("Create one buffer object and one context");
+       igt_subtest("one-bo-one-context")
+               basic(dev, CREATE_BO | TEST_CONTEXT);
+
+       igt_describe("Create one buffer object, one context, and submit");
+       igt_subtest("one-bo-one-context-submit")
+               basic(dev, CREATE_BO | TEST_CONTEXT | POST_SUBMIT);
+
        igt_describe("Create one userptr object");
        igt_subtest("one-userptr")
                basic(dev, CREATE_BO | TEST_USERPTR);
@@ -235,6 +280,10 @@ int igt_main()
        igt_subtest("map-mmap-fork")
                basic(dev, CREATE_BO | MAP_BO | MMAP_BO | DO_FORK);

+       igt_describe("Check context rename works");
+       igt_subtest("context-rename")
+               context_rename(dev);
+
        igt_fixture() {
                amdgpu_device_deinitialize(dev);
                drm_close_driver(fd);
--
2.56.0

