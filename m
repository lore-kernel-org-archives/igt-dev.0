Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E193606A32C
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 15:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zcqbYYSJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F02010E74D;
	Thu,  3 Dec 2026 15:30:18 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010060.outbound.protection.outlook.com [52.101.85.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AE3010E74D
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 15:29:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQfHrxjnLMYt1SBJglQhzIYl8aYAYVeEXhYEU9xB4jtQ57MDBlNErO7FtBFwrMsORJsiuQ3XAbgWKrGZRu2S/GOI+jTgUMoxycuHAde4XkP4yISCfFNKHAIaTF4QXKn1aDWly8k5GTmeksdqTaQBkQ+gfxbrFJe2faPlKDsM9PeWp3zUu/7oTtmYERGj4iyXm3lqmvtfVktJo90iEr3e+umH6EoIc5y4g9lCDJn5OkVir12tL2v63NYnqyH3PHCkzQUEsLG2PoIcF6n3oB8BuK6PL9l6CsSPYEGjLuHdD6yVBHaowGlUSxSN11R9TftFNJU6lKkYCqHatIEN4Uojlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JD1LFL0mhtV4GhgFSzJX0pjPbKrbmvVRu2G3RJWJdrQ=;
 b=xR3GFr7oq1JhVvgPdo5cAAGZOiAadw5zvnkGHKyjrlykBYDXo3iXM5wmzGCqJmZsfJ3TDMbUwjMFr5fiNB237osrtZpbGdCsblTEc5gCg6aRkBcpWJzvgkpmPNIgCzt5Suze/QIZbN8GzwsSMkzxXvWIKfMRLNCIG4/wJ7nonsmSR5y7TBtLjlHNjhP/iYuUXE0OU2Fn+yWGmrrfeqJ99WUag14ApvzoyGYr70COIhTmJ+Jma/diXIfThNBWtOKVxmNez3nbRNTEW9c6VjN36S17Rnu9AsEDLhWJh7a7A3ezeiN9roGM6eRG71SDTjnlH80oqBRt9dv22v4oEsqNzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JD1LFL0mhtV4GhgFSzJX0pjPbKrbmvVRu2G3RJWJdrQ=;
 b=zcqbYYSJMlsB48vjDll1O7bMITAmMioNR/fZ8zcZJ8Fh7P55pQZkUyA8CUoHgB4VPfio0rptkfVGK5WZRUU8m9hW0cERcfza8gdKyotxY+4SEFR3icJeviPmXim6UfH/1xDasBjlIwheP/Q0H7LQ3WqM6Yll078pQbh5OW/fPiE=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by SA1PR12MB6970.namprd12.prod.outlook.com
 (2603:10b6:806:24d::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 15:29:08 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 15:29:08 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 04/10] tests/amd/gem_list_contexts: Add basic test
 for DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS
Thread-Topic: [PATCH i-g-t 04/10] tests/amd/gem_list_contexts: Add basic test
 for DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS
Thread-Index: AQHdYv3l54Kzgodb70266Tm1PSUTPLdLr+Kq
Date: Thu, 3 Dec 2026 15:29:07 +0000
Message-ID: <CHAPR12MB9992477F6A9D7A2595FE66EC8FEF4B2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-5-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-5-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-03T15:29:07.604Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|SA1PR12MB6970:EE_
x-ms-office365-filtering-correlation-id: 6aec138c-1752-49f9-cc2c-08df51522c29
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: HJjZAuP+Jwv3g1iSVTLdQEIW/KrbVUSc2OrEAYcFtGmStoi/wdHAX+JFnZZE8dqjIEkaI/N1Kc4+9ZIh2FhgONHsQR+S0Y18/5vyYJp+xUle04lM75KDE+UaitwHtspXK6xo4J8rZx8+3j1Y3mMtTHqJqWivcaPxVtiZhOXyu9DkwMxdmvksuMIy003kXdDjSwM+MwCTLaS8GQix3EcA1Krz6Y0VmIM8pi1fy5FhhoRCpKaK4Cye/1TavhPbVNOTL4iAOuolQT2NlRkX1jcgllY7tSl75MRsanTEPdXfucuwmtC0Um/q1N4rHPYDiQvd6QIHrJwzPbc7PPVsNg+ijj8aNsApTmt4tjiTkUVsuOqduAp5hM6O0qlysjTNvbea/9CIAKWMjPC0kMStxPcPwO+1ZNvkJgfKOSEloCxoauhBG+CxXDz3PGwSgxFN3xpsDwuSH2bVpgmpBG57gxJxQ36Y1jg7qBWUoQCc4nuSFlhQrMOWOOejv2IHphes671U93fKeTzV+BSf8/0pXLNRbTLKLqXoVTUH+MjiBoU1kSeXUHoOOiPLCeTUaTGGmN4HfI1OXfl/Xbf8EDsorJrc8/TA2bjx8EYtHmkSRo6w2uXrhaIjdqHWbYPicjevaU2s7OMLPig41KLk6thmER9U9AT4Rstzx58dfRBOU33l/fzKptfKXTbi5CeqSmrKfo5ef2XuMovi/lv+jxkq9IXjmUUP+t+rmqjSx5YK7lMG1Go=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rvaRHxstbwugxd7/8QoSS81zX6FXkvXWCSKuIIFBduZptHco3k0i4SaxDkbJ?=
 =?us-ascii?Q?Aea/BzE6ko9F8X3sIZ39yUFx8f1wYtHmZBkcieIG0XA7uEjszB1Xu+evwaSP?=
 =?us-ascii?Q?yF21fwa+QhIoMzset5PyzfHyFBLN9tQAFBsar7DVxoZzLPO09LuUXGDtV3LU?=
 =?us-ascii?Q?Uq9XHYvw3fAk/JMGN9iPNUp9IcGExA93Ifq/E8D1rUNAaXVuoaKPaR58/HSh?=
 =?us-ascii?Q?/3lZPs3Yp3kA5VegeAXxJdMgQJ4bwsahDdzH7BP1QpKJShozQIFiRyjzy6pg?=
 =?us-ascii?Q?h+Ys4NYYtOjc66zHrVR6cfuTioJ6DoJUqL+5VyNUhSgymR7IuaGdibq+Y+nr?=
 =?us-ascii?Q?FQdL5lmVJkfpfaCWGcSPGhAK7CyLMMyWdYrQCZ+jdAt6Pkfmprr0Odgcsy0r?=
 =?us-ascii?Q?mjmeDKQ8F8lXKL8GwT2Y/HEV/GGKLjZUR7b4tPvqF24mSffmCKXeDrqmBjoy?=
 =?us-ascii?Q?gOGZTiIRmd4QkFu9mN5+sLRjNUuOIxxuYnwdZ5F4xumOvU3u8bzvjFhdpZb8?=
 =?us-ascii?Q?fg4MTUGBI/OwaTZ9ctriz2I8M1ViafGIon3yuURJ3Vy3H2XIgGjquR6lOCZz?=
 =?us-ascii?Q?ZXiKW5XNXVgv3p2KOKooXUESJASLNlOaSTguFS1Ak0KgPF9w1Lpmj+JdUI3X?=
 =?us-ascii?Q?c8BSyrlurTQcItAlSxPOD5PWqnW+NhICgekjtRAEiswGuyFJmSwhic5h8ZgR?=
 =?us-ascii?Q?LzT3XcI5fuDCV+Tspd0khCBfzQ1rqyiUh7Bp7p9/7DP0TVrrW8PR++h8gJAc?=
 =?us-ascii?Q?OXml2uhaxT0Gp5oWkJH3hta0IEavmoPzKje/lWqHJZqjR3Rg/aSs8iJ/N5BI?=
 =?us-ascii?Q?9UXXHl2Cj6tG3l9gjzma4G5wbniWRKWxX0BPwcAzA1/o3K2u/c0offD1CWOk?=
 =?us-ascii?Q?eNOOPtUPHU97BZVE9YH1fpt1N/WQBqxL4yh1A+b8DJ0JnpVJ2Uk4tGgebtnf?=
 =?us-ascii?Q?LVUIRzJkOp3mnmV95ZUlvHI+Z/5rPtNcEsmrEemrLQKqMkNnDfNTuaEu6LW4?=
 =?us-ascii?Q?mUJE508nNfpdFLt3hPm9OZcIUyj10suGan2tZH6ImnWhFUm6taOafYQalmip?=
 =?us-ascii?Q?lnGhYlgmnyv5O/wnwz7ZYV9duvE6V5+2xPhYSrZLHoyf+9xP1h19C8Ynt3xB?=
 =?us-ascii?Q?XECRSt5Xob4QyU7A3Fylg58IKImn4/bBc8w0ly+f1LLPSA0M4kX2mjKpbQim?=
 =?us-ascii?Q?Y9OoxXm0WttP4COXSpLhXMNXt/FMS0PVFqZW7dz4/i1wR9wwAKoy3hsxN4E4?=
 =?us-ascii?Q?QntBfPieSosTUNexzCzVvUSNQGt/B0UE+UYK8vzUYW4NC3TyHtvoiXchIFM4?=
 =?us-ascii?Q?q3n+l8rLKrkv4BS1DVfSL+12lCdP9fNhHfj3Xsk6q/IE5rP4OYKBrlwV5J5c?=
 =?us-ascii?Q?BsXQf7VAeyY821I5Akjd1OC7/jYNEavB55wa6lKUDYUU/EVNIQiuxgq+Kb6w?=
 =?us-ascii?Q?dC8I+zVsZb9qbNhlf7XoXSGiPRuOrlxuxHxehl1nNpCZIqqTZv4/BSfDtqnP?=
 =?us-ascii?Q?WSgCxaEuc5T6AXSPHJKdHoKISy2sSd0wAwZ3x5lspzZTu/4XWzRSd9tEeJ1K?=
 =?us-ascii?Q?Et8PTgcpLKQPwLKZVVXrAK4j5gmXQQ4dfkwKeK8JemWi4oHZMPwFo9gVARJO?=
 =?us-ascii?Q?aVlaAqxRtIpSstAY/En0prTkdGPTuFaX337FO1J2iYhlgyyOw2543edrSVFO?=
 =?us-ascii?Q?tJlLfM9wFudADKajR3DIlYt9fovPIltS7jvrPPJTunZl0VVD?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6aec138c-1752-49f9-cc2c-08df51522c29
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 15:29:07.9509 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: U4n76+gMemCPR6YDMMrn7Ju5fhyLpXgBTBH7Z4xyABZnND/Jhbppm+6r/SKAjN/I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6970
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

>+#define DRM_AMDGPU_GEM_LIST_CONTEXTS   0x1C
>+#define DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS DRM_IOWR(DRM_COMMAND_BASE + DR=
M_AMDGPU_GEM_LIST_CONTEXTS, struct drm_amdgpu_gem_list_contexts)
>+
Could these defines be put behind an ifdef so they don't conflict with upda=
ted versions of amdgpu_drm.h when that gets updated?

Otherwise looks clean

David

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 04/10] tests/amd/gem_list_contexts: Add basic test fo=
r DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS

Just some basic test cases to verify input checking and normal
operation.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: David Francis <David.Francis@amd.com>
---
 tests/amdgpu/amd_list_contexts.c | 233 +++++++++++++++++++++++++++++++
 tests/amdgpu/meson.build         |   1 +
 2 files changed, 234 insertions(+)
 create mode 100644 tests/amdgpu/amd_list_contexts.c

diff --git a/tests/amdgpu/amd_list_contexts.c b/tests/amdgpu/amd_list_conte=
xts.c
new file mode 100644
index 000000000000..94d4d945f09b
--- /dev/null
+++ b/tests/amdgpu/amd_list_contexts.c
@@ -0,0 +1,233 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright (c) 2026 Valve Corporation
+ */
+#include <sys/ioctl.h>
+
+#include "igt.h"
+#include "drmtest.h"
+
+#include <amdgpu.h>
+#include <amdgpu_drm.h>
+
+#include "lib/amdgpu/amd_memory.h"
+
+
+#define DRM_AMDGPU_GEM_LIST_CONTEXTS   0x1C
+#define DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS DRM_IOWR(DRM_COMMAND_BASE + DRM=
_AMDGPU_GEM_LIST_CONTEXTS, struct drm_amdgpu_gem_list_contexts)
+
+struct drm_amdgpu_gem_list_contexts {
+       /* User pointer to array of drm_amdgpu_gem_list_contexts_entry */
+       __u64 contexts;
+
+       /* Size of the contexts buffer / Number of contexts in the client (=
if larger than size of buffer, must retry) */
+       __u32 num_contexts;
+
+       __u32 padding;
+};
+
+struct drm_amdgpu_gem_list_contexts_entry {
+       /* gem context handle */
+       __u32 handle;
+
+       /* AMDGPU_GEM_LIST_CONTEXTS_FLAG_* */
+       __u32 flags;
+
+       /* context initial priority */
+       __s32 init_priority;
+
+       /* context override priority */
+       __s32 override_priority;
+
+       /* pstate flags */
+       __u32 pstate_flags;
+
+       __u32 padding;
+};
+
+static uint32_t ctx_create(int fd, int prio)
+{
+       union drm_amdgpu_ctx ctx =3D {
+               .in.op =3D AMDGPU_CTX_OP_ALLOC_CTX,
+               .in.priority =3D prio,
+       };
+       int ret;
+
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_CTX, &ctx);
+       igt_assert_eq(ret, 0);
+
+       return ctx.out.alloc.ctx_id;
+}
+
+static void ctx_free(int fd, uint32_t handle)
+{
+       union drm_amdgpu_ctx ctx =3D {
+               .in.op =3D AMDGPU_CTX_OP_FREE_CTX,
+               .in.ctx_id =3D handle,
+       };
+       int ret;
+
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_CTX, &ctx);
+       igt_assert_eq(ret, 0);
+}
+
+#define TEST_PADDING           (1 << 0)
+#define TEST_FAULT             (1 << 1)
+#define TEST_TWOPASS           (1 << 2)
+#define TEST_PROBE             (1 << 3)
+#define TEST_PRIO              (1 << 4)
+#define TEST_OVERRIDE_PRIO     (1 << 5)
+#define TEST_PSTATE            (1 << 6)
+
+static void basic(int fd, unsigned int num_ctxs, unsigned int flags)
+{
+       struct drm_amdgpu_gem_list_contexts_entry entry[num_ctxs];
+       struct drm_amdgpu_gem_list_contexts list =3D {
+               .contexts =3D (uintptr_t)entry,
+               .num_contexts =3D num_ctxs,
+       };
+       uint32_t ctx[num_ctxs];
+       int i, ret;
+
+       igt_require(!!(flags & TEST_OVERRIDE_PRIO) !=3D !!geteuid());
+
+       for (i =3D 0; i < num_ctxs; i++) {
+               int prio =3D ((flags & TEST_PRIO) && (i & 1)) ?
+                          AMDGPU_CTX_PRIORITY_LOW : AMDGPU_CTX_PRIORITY_NO=
RMAL;
+
+               ctx[i] =3D ctx_create(fd, prio);
+
+               if ((flags & TEST_OVERRIDE_PRIO) && !(i & 0x1f)) {
+                       union drm_amdgpu_sched sched =3D {
+                               .in.op =3D AMDGPU_SCHED_OP_CONTEXT_PRIORITY=
_OVERRIDE,
+                               .in.fd =3D fd,
+                               .in.ctx_id =3D ctx[i],
+                               .in.priority =3D AMDGPU_CTX_PRIORITY_LOW,
+                       };
+
+                       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_SCHED, &sched);
+                       igt_assert_eq(ret, 0);
+               }
+
+               if ((flags & TEST_PSTATE) && (i =3D=3D 1)) {
+                       union drm_amdgpu_ctx ctx2 =3D {
+                               .in.op =3D AMDGPU_CTX_OP_SET_STABLE_PSTATE,
+                               .in.flags =3D AMDGPU_CTX_STABLE_PSTATE_STAN=
DARD,
+                               .in.ctx_id =3D ctx[i],
+                       };
+
+                       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_CTX, &ctx2);
+                       igt_assert_eq(ret, 0);
+               }
+       }
+
+       if (flags & TEST_TWOPASS) {
+               if (flags & TEST_PROBE) {
+                       list.num_contexts =3D 0;
+               } else {
+                       igt_assert(num_ctxs > 1);
+                       list.num_contexts =3D num_ctxs - 1;
+               }
+               ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS, &list=
);
+               igt_assert_eq(ret, 0);
+               igt_assert_eq(list.num_contexts, num_ctxs);
+       }
+
+       if (flags & TEST_PADDING)
+               list.padding =3D 0x13ac5;
+
+       if (flags & TEST_FAULT)
+               list.contexts =3D 0;
+
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS, &list);
+       if (flags & (TEST_PADDING | TEST_FAULT)) {
+               i =3D errno;
+               igt_assert_eq(ret, -1);
+               igt_assert_eq(i, (flags & TEST_PADDING) ? EINVAL : EFAULT);
+               goto out;
+       }
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(list.num_contexts, num_ctxs);
+
+       for (i =3D 0; i < num_ctxs; i++) {
+               struct drm_amdgpu_gem_list_contexts_entry *c =3D &entry[i];
+               int prio =3D ((flags & TEST_PRIO) && (i & 1)) ?
+                          AMDGPU_CTX_PRIORITY_LOW :
+                          AMDGPU_CTX_PRIORITY_NORMAL;
+               int override_prio =3D ((flags & TEST_OVERRIDE_PRIO) && !(i =
& 0x1f)) ?
+                                   AMDGPU_CTX_PRIORITY_LOW :
+                                   AMDGPU_CTX_PRIORITY_UNSET;
+
+               igt_assert_eq(c->handle, ctx[i]);
+               igt_assert_eq(c->flags, 0);
+               igt_assert_eq(c->padding, 0);
+               igt_assert_eq(c->init_priority, prio);
+               igt_assert_eq(c->override_priority, override_prio);
+               if ((flags & TEST_PSTATE) && (i =3D=3D 1))
+                       igt_assert_eq(c->pstate_flags,
+                                     AMDGPU_CTX_STABLE_PSTATE_STANDARD);
+               else
+                       igt_assert_eq(c->pstate_flags,
+                                     AMDGPU_CTX_STABLE_PSTATE_NONE);
+       }
+
+out:
+       for (i =3D 0; i < num_ctxs; i++)
+               ctx_free(fd, ctx[i]);
+}
+
+int igt_main()
+{
+       int fd =3D -1;
+
+       igt_fixture() {
+               if (geteuid() =3D=3D 0)
+                       fd =3D drm_open_driver(DRIVER_AMDGPU);
+               else
+                       fd =3D drm_open_driver_render(DRIVER_AMDGPU);
+       }
+
+       igt_describe("Check padding");
+       igt_subtest("padding")
+               basic(fd, 1, TEST_PADDING);
+
+       igt_describe("Check fault");
+       igt_subtest("fault")
+               basic(fd, 1, TEST_FAULT);
+
+       igt_describe("List no contexts");
+       igt_subtest("no-contexts")
+               basic(fd, 0, 0);
+
+       igt_describe("Create and list one context");
+       igt_subtest("one-context")
+               basic(fd, 1, 0);
+
+       igt_describe("Create and list many contexts");
+       igt_subtest("many-contexts")
+               basic(fd, 1024, 0);
+
+       igt_describe("Create and list many contexts with different prioriti=
es");
+       igt_subtest("many-contexts-priorities")
+               basic(fd, 1024, TEST_PRIO);
+
+       igt_describe("Create and list many contexts with different prioriti=
es including override");
+       igt_subtest("many-contexts-priorities-override")
+               basic(fd, 1024, TEST_PRIO | TEST_OVERRIDE_PRIO);
+
+       igt_describe("Create and list many contexts in two-pass mode");
+       igt_subtest("many-contexts-two-pass")
+               basic(fd, 16, TEST_TWOPASS);
+
+       igt_describe("Create and list many contexts in two-pass probe mode"=
);
+       igt_subtest("many-contexts-two-pass-probe")
+               basic(fd, 16, TEST_TWOPASS | TEST_PROBE);
+
+       igt_describe("Create some contexts one of which modifies pstate");
+       igt_subtest("many-contexts-pstate")
+               basic(fd, 16, TEST_PSTATE | TEST_PRIO);
+
+       igt_fixture() {
+               drm_close_driver(fd);
+       }
+}
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index 2dcc3228b583..a915cf66a268 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -28,6 +28,7 @@ if libdrm_amdgpu.found()
                          'amd_jpeg_dec',
                          'amd_jpeg_queue',
                          'amd_link_settings',
+                         'amd_list_contexts',
                          'amd_list_handles',
                          'amd_lockdep',
                          'amd_max_bpc',
--
2.56.0

