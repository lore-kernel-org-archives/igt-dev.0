Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7C1606A337
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jqzuIzOt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C581D10E5B6;
	Mon,  7 Dec 2026 15:22:08 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013057.outbound.protection.outlook.com
 [40.93.196.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D00C10E5B6
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 15:21:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=whl0VyYpsDYen+9j68rS0AtpXyXYonepO+jGqQfJwrQLaGmivjb8qjuSSE0JCOXYa/DQOHamCePnnF9IQq9OYVlbAVn6rDLgQ4snLELw4qPL1K1IKSt7xdDx/z2rsRbSl/dcbIrB94AeiXr1+q/pox9r9keIrEWwhWC/3QG8PWVfyh0Nt3NGRiBGMh1+59J5jXRKc/dU+JII4j9yiz/vBeXXm/dewTWN681sEYuZe1XgHsQNY1i0aCjzYpKIxOt0ZJQrTiv7tSYJhZN6QXqYcszFH2bqjlLOte1PEnNvZxzYv66tTHjHcLDknoKN4i9igaTTQVOb/e+vxT9H9pCb3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=acxYdMNLQGzjHRNbim4ArMas8bTxpf8KcyDbWglnw6c=;
 b=P0SoDmq0iHMvx9YpSeprbqAiNN20VOjILEwEJ/8n+ANE+LukXLjhwmC3yeUmkslpNIy4XIAqTBXB3VKGnqnZ8FVxmKolCQ+45SmsGC4ioFlCsgNleSuLrphAebjeW0b1nSgBqz8LHbqI+g0UthLiInr5ad1fkupy3BFI9HmKdF/y9n7/eSTd1EsdlWqPF+GoNK4TUXOMHzlG1Ksa+Ks85jtZt1O8xFRZhOK8ThAdh/awYQ1Mh7FiZaJV7fnZApaGlJPjLhytwMo3du9SkoIQxMu9eL/hYKPTRTfcJuF60zq/AG20VN9RrQQYdFTQfo5/OTdScX6nJ5RimQ5oHQGsTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=acxYdMNLQGzjHRNbim4ArMas8bTxpf8KcyDbWglnw6c=;
 b=jqzuIzOtD8sfYjjFg+Zmik0HccnfxPHBcgsNYp/ENF36TvCD03B3hldwsAUXtmHLVU3O/bD3rOUqjDf9WEBYpyiN25GGju4iHni9pMSUY932vLyY/cWbMKeJv3lwINeWpYzZtLaJJj+VGt2UqBe+DPxvTE5ZJVC/Bi16GBqH5MQ=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by MN2PR12MB4421.namprd12.prod.outlook.com
 (2603:10b6:208:26c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:20:59 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:20:58 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 10/10] tests/amd/criu: Add buffer object content
 verification tests
Thread-Topic: [PATCH i-g-t 10/10] tests/amd/criu: Add buffer object content
 verification tests
Thread-Index: AQHdYv3l689oW+pZxUy6jWbNYbFlTbdR9vhB
Date: Mon, 7 Dec 2026 15:20:58 +0000
Message-ID: <CHAPR12MB9992473336D7266AE574D7E306EF572@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-11-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-11-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T15:20:58.567Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|MN2PR12MB4421:EE_
x-ms-office365-filtering-correlation-id: 049ac14d-de85-486b-9081-08df5475b24f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: GjesKs7BeBg8U0D86AouaEGFZcMnshTsteHv8TgWPiNKp8ikRZWqVYEyXspjadstJgHiB+fjmhBbhs/2+ecHlmmoUuGXDRahA6KTsEZ0z1Fj+dPUHcV7KVP6VUESDhST36Iyr3WTqeKGSMogJ4sIhdCxb9hwnTIxhL7RwqBhi2DGBPocYgrp1l7w6VjLo8v23pWevMjIWe0ga9koS8sh2d6udNiBXsjtd4HyOzC8IliHo1auJ973CjVwd2ZHPUXxbDGGvo3b1DXsUwFPfqtJ/hYK2rg7PDxz6Vi3cUX7CwV1HJzmT+b4Jbn6Kyc8eUTSm3PEAU4l3N/KlexpdbqgbuR855eqUGuvuweX5qgd0wxbXAyANm/QBgwQKUr+L4oqz+iTgQBAep6lkNdujD4fzdjI1xKeYWI63PzFtpTcMqMQOgTsGTC7sZai4ExrXz+cE3qOvdrTvde/kmSo0WLQZJx0D9qdOFgH3NYAMRfl6+P1KGAjptNBC6EcMgnC4JZkrsyGHwqk+2YfInXJ0B2w6le8D6fJI8RcDIZRI//FYCONfGaQqbs+Nad4J10BDDq9dTPSeoYxY6ygVbSM4P3nqdsYPjF63BBJ7Wdi74eNhmRqlacIsGxDnE1eaA3ua1lEstKsJkU6hUZo9P/MIel81jGniMr0WTd+lfd1qsEL6gXSktTRy7sPYhede79SBL1yOtzzn5oyZGD7HXiHmaK+RTRvyEyvMADEmadKu77tWKs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?QM5yxxInmInWfzgSQwhBgrIshQUPvjjseBeqc0QVzFKgLGzxGbFjcPBLFq+J?=
 =?us-ascii?Q?Rdj5Fr+KgpVixt/Rk3zb5s5HaDtdrwXWLU9jR09y3Mp12TaGnlwcv+AEUVfT?=
 =?us-ascii?Q?Rj3uIYQHxsw/fFlU6dTeHXNU2Nib4tp8Odrtq0uEfCExCHSOlvX2F8iqyai+?=
 =?us-ascii?Q?Kj7SwrNQcsCfoU2N45GzyahoSSzGkzvLz3hP4Her+c6Ofl0rgsRmy/0DOa0o?=
 =?us-ascii?Q?lehzTGkR/HJE1u9s7oaWxrmOa8oLxgUeb5u502br7VHBb/VpCX22f31pZGew?=
 =?us-ascii?Q?neByJzK+twHk8ZlILZG0PP0CehnIxGwFxjDTqEBo4terAdv6kqI714riK9vA?=
 =?us-ascii?Q?9drpydY5Lhy1As6wvFLH6Z8CUhcR2IkeXYfAXg/lY6H24/DLVU966O4xhm60?=
 =?us-ascii?Q?f2o10RHTlrxvqOQ5XLAg/MDkouWNgUwKejEjZfkQiRad5n4+RVIP5402eXcK?=
 =?us-ascii?Q?iwunOs7w3E7sSgZFmZz4l8hBc4vNmY+xQ5wesJS+dFsU8D3z40bWLOpOiXos?=
 =?us-ascii?Q?JlpMZQ59cBvR6jnR+PJFGrGSIv0bLmqop5G1Y0JepwRLJCBYky4aEJzCXzIX?=
 =?us-ascii?Q?/qH7o2H6SsR3Ab0G9HbjQFhVykDRlJDExKEzWPHC+hPuPZV1AymgVncZGyuK?=
 =?us-ascii?Q?ovt2n8MFpVQnSCLU5r4XoA6Kt/2k6y6PwoTOI6LOaHPyFPGnt7BrvnN+S92l?=
 =?us-ascii?Q?7AoWf9apVr6o14TIGIf4N3KS96Ow81w7D6YcFAhqq6Q6RBKoFEGVenDGZeca?=
 =?us-ascii?Q?F3F/o5mvKcOBiVW3M00T8Y/Pqh0cb3UKZbGkHomz+Yb/YS1vshfaB6sIK2g5?=
 =?us-ascii?Q?QATtJtelRWeDd7/6uKV00C8eY/QjxzHbweO3MVN1FwBddqjDt1WtN6bS8c4/?=
 =?us-ascii?Q?tKoQ9+HS8a3YuoBI11PF9CHwqUwTHosdarTOjaWP1Z7nswKqCjVKy8kr50On?=
 =?us-ascii?Q?ttxWMMXHEyBEivkoaCVXhUuVAqrZfeOurHSo/sitTmLiPJHbXUVfdxplC849?=
 =?us-ascii?Q?VA7TWdOanBrfoUON99YiitUl8vjJIYm1kJiaBw8UShP2lQyxjGnv8rVOgKV/?=
 =?us-ascii?Q?xrLvUX53LslbTqnKh1kFQQ5rmI5qtew1i962B7IupWruIWohU/XIza9Y0g51?=
 =?us-ascii?Q?H6kYgNCWIlI6QXFyhR7OHT8n6M7QnNVJQAyxMUFpoQvG2TzYkk/Pm/6qtOR2?=
 =?us-ascii?Q?tJZOHw4ZWlPUJEAQOZl+s9vfZsTenMmVo2MTYOR8oHiDyg0s7VDzCSgVM8df?=
 =?us-ascii?Q?jgeBAr//uX31LgHa/cvewt+BEIMCbv6tlgI3SPMnMrakJMdzIShRLTDehDQB?=
 =?us-ascii?Q?5SJEWO473WT3XQKYrVKRTFkxqHITiOBmLJBUOvyETbdHGbI8Hk9GfpB+954+?=
 =?us-ascii?Q?YzZ7Wo9OSVObQiMu/PQd4CYlHZ9k2t/qi83nmRu7lRdPF2d9X4tMs7QzjuZB?=
 =?us-ascii?Q?NQnPgIDJxFTZbDv4iqxe+1m/JKSsfBAedoaUYiL4JBQDgxJKBwcoIRND4kFk?=
 =?us-ascii?Q?mE3pVTL2Wu7YtDqMibsClLI2gQiWg67130I7pcB555NKc2Z1Dpy5MoHc1WZD?=
 =?us-ascii?Q?0HgUtXXlWOa+rnkeZyv00l2EDOs155IFdIC7nu98pelc6bzsQvk1apQED9Ax?=
 =?us-ascii?Q?VPBkcZUrtpun3IA7h7IuE8WOFku8+CVANLwkDz8gagzVClz1YzCRpRx7168o?=
 =?us-ascii?Q?zSMpu3QKqcQ4E0n++//jMNZKAfnGma0V2s0C9CvmoeK1Dw2u?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 049ac14d-de85-486b-9081-08df5475b24f
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:20:58.9064 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cf65rVE/nEhec7fdrIFDzcUfYVtKARh8mbnJrwDRyXkUzYnF5uzU9yZnq5FIqfGA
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

>+                       for (int j =3D 0; j < BUFFER_SIZE / sizeof(u32); j=
++, ptr++)
Nit: Could j be defined next to i instead of in the loop?

With that changed, patch is
Reviewed-by: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 10/10] tests/amd/criu: Add buffer object content veri=
fication tests

So far the tests only looked at whether clients with different
combinations of amdgpu uapi usage can be checkpointed and restored,
with the exception of the busy client test which also required the
indirect buffer content to be somewhat preserved.

Lets add some more detailed content verification to some paths via a
couple of new subtests.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 tests/amdgpu/amd_criu.c | 45 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
index 490661dd4f22..74f539f5e0c8 100644
--- a/tests/amdgpu/amd_criu.c
+++ b/tests/amdgpu/amd_criu.c
@@ -29,6 +29,7 @@ static void wait_checkpoint(void)
 #define POST_TOUCH     (1 << 6)
 #define POST_SUBMIT    (1 << 7)
 #define TEST_CONTEXT   (1 << 8)
+#define VERIFY_CONTENT (1 << 9)

 static void basic(amdgpu_device_handle dev, unsigned int flags)
 {
@@ -88,6 +89,15 @@ static void basic(amdgpu_device_handle dev, unsigned int=
 flags)
                }
        }

+       if (flags & VERIFY_CONTENT) {
+               for (i =3D 0; i < num_bos; i++) {
+                       uint32_t *ptr =3D addr[i];
+
+                       for (int j =3D 0; j < BUFFER_SIZE / sizeof(u32); j+=
+, ptr++)
+                               *ptr =3D 0xdeadc0de;
+               }
+       }
+
        if (flags & TEST_CONTEXT) {
                ret =3D amdgpu_cs_ctx_create(dev, &context);
                igt_assert_eq(ret, 0);
@@ -166,6 +176,15 @@ static void basic(amdgpu_device_handle dev, unsigned i=
nt flags)
                igt_assert_eq(ret, 0);
        }

+       if (flags & VERIFY_CONTENT) {
+               for (i =3D 0; i < num_bos; i++) {
+                       uint32_t *ptr =3D addr[i];
+
+                       for (int j =3D 0; j < BUFFER_SIZE / sizeof(u32); j+=
+, ptr++)
+                               igt_assert_eq(*ptr, 0xdeadc0de);
+               }
+       }
+
        if (flags & MMAP_BO) {
                for (i =3D 0; i < num_bos; i++)
                        amdgpu_bo_cpu_unmap(bo[i]);
@@ -220,7 +239,7 @@ static void context_rename(amdgpu_device_handle dev)
        igt_assert_eq(ret, 0);
 }

-static void busy_client(amdgpu_device_handle dev)
+static void busy_client(amdgpu_device_handle dev, unsigned int flags)
 {
        struct amdgpu_cs_fence fence_status =3D {
                .ip_type =3D AMDGPU_HW_IP_DMA,
@@ -246,6 +265,14 @@ static void busy_client(amdgpu_device_handle dev)
                                      &ib_mc, &va_handle);
        igt_assert_eq(ret, 0);

+       if (flags & VERIFY_CONTENT) {
+               /*
+                * IB buffer is just a buffer and it is alredy mapped so we=
 can
+                * use it to check if buffer object content has been correc=
tly
+                * preserved.
+                */
+               memset(ib_cpu, 0xff, 4096);
+       }
        *ib_cpu =3D SDMA_NOP;

        ib.ib_mc_address =3D ib_mc;
@@ -271,6 +298,12 @@ static void busy_client(amdgpu_device_handle dev)
        ret =3D amdgpu_cs_ctx_free(context);
        igt_assert_eq(ret, 0);

+       if (flags & VERIFY_CONTENT) {
+               igt_assert_eq(ib_cpu[0], SDMA_NOP);
+               for (int i =3D 1; i < 4096 / sizeof(*ib_cpu); i++)
+                       igt_assert_eq(ib_cpu[i], -1);
+       }
+
        amdgpu_bo_unmap_and_free(ib_handle, va_handle, ib_mc, 4096);
 }

@@ -321,6 +354,10 @@ int igt_main()
        igt_subtest("mmap-one")
                basic(dev, CREATE_BO | MMAP_BO);

+       igt_describe("Mmap one buffer object and check content");
+       igt_subtest("mmap-one-check")
+               basic(dev, CREATE_BO | MMAP_BO | VERIFY_CONTENT);
+
        igt_describe("Map and mmap one buffer object");
        igt_subtest("map-and-mmap-one")
                basic(dev, CREATE_BO | MAP_BO | MMAP_BO);
@@ -339,7 +376,11 @@ int igt_main()

        igt_describe("Busy client test");
        igt_subtest("busy-client")
-               busy_client(dev);
+               busy_client(dev, 0);
+
+       igt_describe("Busy client test with content check");
+       igt_subtest("busy-client-content")
+               busy_client(dev, VERIFY_CONTENT);

        igt_fixture() {
                amdgpu_device_deinitialize(dev);
--
2.56.0

