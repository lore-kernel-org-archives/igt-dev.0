Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D10606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 14:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0DaWJch/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C97A110E897;
	Fri,  4 Dec 2026 14:41:40 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010046.outbound.protection.outlook.com [52.101.61.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3CE010E873
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 14:40:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNsCt2qBa4TbYnTEz/cB4hlIhxOEBTsoYpTsaUfFTb8nq7iOwo2NqWBlP1w6DBaAOR49j8zyzSvNtjpOc+QNI6pOKWkoH824j0RIl/QV+QgzggOSuL+/JoaQAP49wQbJu2SOCbxVEsZpC00V2b8Sg7cFKX+HIy6XFT1i5AozjSPr9zzAkM5ADZbeveWt80rdx5c8D6zZIYvJfb+4B3LddFoBKNg+Xms7zqWTsEeiWtUIuG8sU2TerKogNzUADYl3YzeCsprnhayQnVPX6zINEdclFJhZaPRcTJOgpeuK8LpyQi8wMp1sFyaFQajsdAuk8cnuPTOniGgdIG7uj8R4zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fke+A1AE9aSvMJt1sohQ6gZ4dwUQOs/8ogWN7UMnQ0w=;
 b=BA/p96laS+4jnw7hEscwHrYZLevfKI1xyMDfVIMXEN4XUyWKw77AWJtRcjvEZjqAntwzizfIpR9CoBDhL2QkDb2vVIA92bTRE79BRMkeMvwZjX2MVGjpncVO5yNRrsiezytr0rpg9i2xNeA0L9k5v70jMzkek9sfaPQWYJccIPDoD3KIdi0YJqm2VrOYCuvx3KqaX++uLPc0uEUcdLzAtpk+v+doLYkNFsCJXKcy39P3mQ+Y9P4xXTVDJBvMY5Ng/D27LOkEEOrpp6qYd2T5Dq5Rd1zQg0TgsTLKqOaScNHcrYpYZt51UL6fSLwBHee/EjksEAM57+0V2m1fDf9dCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fke+A1AE9aSvMJt1sohQ6gZ4dwUQOs/8ogWN7UMnQ0w=;
 b=0DaWJch/sIw5Sq+25uYm7tvA8XWMm4pWmmhgQLXgDXPzy4hg3bojn27JrA8rqwJvnf+lfRmwJp4uR8Hv50N+wQb+2oIv6CQOWtQmq7/E9PED+cOdDCMoTK1UjWodmecU6fn5+KCa1mFpL/xbKh8thyLKn2NgDNtxeSx6FbndeeE=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by EAYPR12MB999155.namprd12.prod.outlook.com
 (2603:10b6:303:2be::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 14:40:31 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:40:30 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases
Thread-Topic: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases
Thread-Index: AQHdYv3kheY8dAVlfUegrWJOZNjEArdL+ov+gADmDQCAAFPxhw==
Date: Fri, 4 Dec 2026 14:40:30 +0000
Message-ID: <CHAPR12MB9992475853BE7A3A694D8FB07CEF4A2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-6-tvrtko.ursulin@igalia.com>
 <CHAPR12MB99924787C3868A45CABBC23EDCEF4B2@CHAPR12MB999247.namprd12.prod.outlook.com>
 <6049e88a-7051-47ad-91a1-232db42f74c8@igalia.com>
In-Reply-To: <6049e88a-7051-47ad-91a1-232db42f74c8@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-04T14:40:29.869Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|EAYPR12MB999155:EE_
x-ms-office365-filtering-correlation-id: 61703ff6-8686-45f5-db3a-08df52148bc0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|4143699003|6133799003|22082099003|18002099003|261009223027099003|261022113327099003|261028144727099003|56012099006|11063799006|260925022911599003|261022105027099003|260925021311599003|10067099003|260925021911599003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|38070700021|261022075727099003;
x-microsoft-antispam-message-info: n2KBVJ0OF8cHyo+PK75/k6v2+cuCGc8ttd6DSo4gnzXjpzWoZZwfg9cQuGXSy4iQgQfT5b1MI/ZLqRDxb0YA98L0growp2xMlsMde6aD+h9HQ0mGRRVNOzuMB3gQjiL0zZ/9d5Q5T/AjyOfr1Rxl3e/oy2MFPrwWiqNLn4t8blEjZqwjkFXMroN0MJJnBKOVpGuA420Fp7DYMlZ6sn7MxUO9f7HarFkuZReJ6a9p8ZgjXlph7IJrkaZeuL/XycSbHe/QsVDnuXA9Er7E8wa+EsxpN10CKrkGcnLkn3MDDXjxE2UkTBd+eKcEeaNwgLLoMZAVvcNtVc0tHl7RjV0p0wGb80MrabKaYyLQHegAqrFTzR3Z+4Mp+H5Vn9pQlE08NQIXJaOHdZyinipzucrjJxbmcicrS0efM6l41pimwFE2EpPfYuXyRo2r6dw05fupTbVPiNolMFgG2iG++YlUubpySolm8D0s58hfIxSefFc5o6tQUJAw4422VdtWbQ0xXk1A05ESzfC4Jk7p6U1dijrHQIbYjEn3PO+citKtbQwCZjaRVCMv0A+BBj7m1LvVEZgCCIyjtD+wRkwfqA9rgYZFBgPhUbKfIE/B6ZTIAJl2Ws63dNMg8d1TDoF06bJkWJm3D4ifoLY3UUmqtzYoufDMBGH/JHlVn8qkknPQQ3i+hKZcbTE0ro/eEfdZjnMcIUDCq5tVbmNH/pf5BJgkMxr4BPH8VxjY7SIf451+o10=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(6133799003)(22082099003)(18002099003)(261009223027099003)(261022113327099003)(261028144727099003)(56012099006)(11063799006)(260925022911599003)(261022105027099003)(260925021311599003)(10067099003)(260925021911599003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(38070700021)(261022075727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?urwp8Q/M+ChGi81BY/ZvNU7k3o1B473vyzwBCeNKGixr/tZkIW4QuFerG62o?=
 =?us-ascii?Q?R7mTJUzLaxExgAQDcV36uvg6YUZ97ye81dymSRbSAGiin/ZRW0S6bmVNd/sz?=
 =?us-ascii?Q?jdh5tnNyuDLxd4i2ENGJCUZ62TuGDlEU0Ai+R4wPFZXsZF2IZ18K0msCORdH?=
 =?us-ascii?Q?lPn09GW9Oa74kl3uRiO549aST+/mj2EZGLH7v+G4uaxvcUUWqrUzQ12a+lkp?=
 =?us-ascii?Q?GKqLP5ZAVctegqT6pkBkdeWHutfndCWTN4m9d58NYVLI4RTQXydnJKAshk8l?=
 =?us-ascii?Q?ZTqbfoFe9Alis6IcRIuqJ1nP94q8cxStGpsr6WsryRYv6GmoLh5PCLjdwvp0?=
 =?us-ascii?Q?cWko6ADrRZx6sl+MuVyA2Pks4naLROErDw8cP4/BJrWsuN9Qx7+qwaqy5UdH?=
 =?us-ascii?Q?yqmTTYmRFBQfLQvEiiOUdzqnzGccFei5Ntyh++lECVq33ubPcJNmQ5FXNXR+?=
 =?us-ascii?Q?DYVuXyIPv44fqdPRn6KYkFm9mFWf6SAxWgzi/uVFFCl0NRwcmzsQG1556CCG?=
 =?us-ascii?Q?cOmUg31kCQ2jVOblov7IsLk8b2L4mAxmvSD278DxG6C2tkq/L0kqlB0w+OEC?=
 =?us-ascii?Q?YGQoFFDyjcBGh7uzDjW2tj4m+bKjJgaCgzRKEltgy51udXsaLpC3ugCS9eko?=
 =?us-ascii?Q?PXkr1pCNlUDhURLND49zvfT3pHK6UWnzg9vpfFJvqinI9qeyzZnSOF3+Mtz5?=
 =?us-ascii?Q?lgv9rn+Zne9J78VqW7Vek4DijIYMFrqm6O6g2wmRLjkZRCBPdtRndfo+F1kS?=
 =?us-ascii?Q?SeaYIWm6vB9aq7KFAPVR39gxdo0tTaEhIjZZcdOZXd632fQzvNKU6tRtyg+b?=
 =?us-ascii?Q?wk67ymYEA//QjO5kd8iPaY2FpofmRMr9h0wKOipUaB7pQoDN/EYyGI5ull9t?=
 =?us-ascii?Q?tm7gLDavXmHjmFeRpn5NxAUhQqpEHAL9O60OeD/l3pzE95jNmTLNw0EziEXs?=
 =?us-ascii?Q?vzPP1xJ0ccIlurMuRgQGk6g3bQ3qElITe4k9OQJtcCKj4/hsVWeny4L02Gf0?=
 =?us-ascii?Q?SloMMP+PRm7i8lgYbGuE46yjq0qEoA4WxOeOUFUi1R62ils25Fo7OgBv6Xhu?=
 =?us-ascii?Q?Ny/U+jp88RKAVXREPHzLKkZwuJRK31ld8hFhnqEddc7eE5u1VgED6WC5HRKd?=
 =?us-ascii?Q?9kQqw2lC7xEQn1OC7R82YB+sxwNZ/OSNv0pJjeOxRob1pcxd7g2Sjx29NNVu?=
 =?us-ascii?Q?W9ylX7N2vOpw9vFiFWA5anlGVIeezsWgjno7Oj0E/1RB1xw/BhvhxpTsOsRu?=
 =?us-ascii?Q?kl8ec8aHblyCaxhr6l+rFl4xvW5O4q3Jy2QFM/s/mfuDNmZsphvSrCUNaTSC?=
 =?us-ascii?Q?ORD86/mzpkJbssy7OO3qIRBkEFHagH7sZ6L9qjKATtuQhlbKbfjYCD66IwK1?=
 =?us-ascii?Q?YCCuuTd9ZZ3PUSY5AwIlTEUhyq7seDMWKZ6rsWIUm3SDvzjx6zrjsVB4JXYu?=
 =?us-ascii?Q?76SqlBH3KHkKpPIGU+5fcu5a332rI2poY+hfK3rFUvQPa7PCvjXwOz7YlJtc?=
 =?us-ascii?Q?TvSw/KeuUxzoyBYOPvNLbxXTt0V7WGy7bNn1Y3mQovYwESWLjhYV3vZB0C0+?=
 =?us-ascii?Q?3S+04Uptc5EjP/8jqD3kIWPpHxLcpP2jtZqko92AESDQSofPqRlJrJHqCXBF?=
 =?us-ascii?Q?itCJ2GXW86rSHajwv/8v1rUjkG+xnsu6HJTPxcl0rnGj/3s47cMMrBJbm6HZ?=
 =?us-ascii?Q?3/f11YBvhfS4vtVjPS2wdlhQPXifTrWSAiBjW2KhWpGgwKhK?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61703ff6-8686-45f5-db3a-08df52148bc0
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:40:30.6768 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KxEvb+Ci+xl/iZlFXRVdb5EPnB5ayWL/3QgDOGv8ELxOEK2FWlP7DKLeRBqHEJBk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999155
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>They are laid out in the series of increasing complexity and my kernel
>series cover letter has a description on how I use them. For example the
>most complex scenario (last patch), which uses all the new UAPI:

Ah, I misunderstood. I thought these tests were meant to be run on their ow=
n, not run in combination with CRIU.

I have been doing similar things with my own ad hoc tests, I think standard=
izing those is a good idea.

David Francis

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, December 4, 2026 4:39 AM
To: Francis, David; igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases


On 03/12/2026 19:57, Francis, David wrote:
> Looking over these tests, I'm not sure this is a sensible way
> of organizing the test suite. Because amd-side CRIU
> mostly just uses the existing create-foo interfaces, this is a lot
> of creating things and then confirming that they're created.
>
> Might be better organized by component so all these create,
> change, list, and free interfaces can be tested individually against
> each other and for all their corner cases.

You mean patches 5-10 in this series are questionable for you?

And by component you mean like patches 1-4?

If so then yes, we can discuss patches 5-10 as they are the manual
tests. But also if we don't have them what is the way to ensure no
regressions in the whole checkpoint and restore flow? Punting the
problem to some other test suite? IMO it is super required to have
something like this somewhere.

They are laid out in the series of increasing complexity and my kernel
series cover letter has a description on how I use them. For example the
most complex scenario (last patch), which uses all the new UAPI:

Terminal 1:

$ sudo ~/build-holo/tests/amdgpu/amd_criu --r busy-client-content
IGT-Version: 2.3-ge37a85b91 (x86_64) (Linux: 7.1.0-rc2-cfs x86_64)
Using IGT_SRANDOM=3D1779805687 for randomisation
Opened device: /dev/dri/renderD128
Starting subtest: busy-client-content
Start checkpointing within 10 seconds...

Now switch to terminal 2:

$ sudo /usr/local/sbin/criu dump -t `pgrep amd_criu | head -1` \
   -L /usr/local/lib/criu/ -vvv -o criu.log -j --link-remap
--tcp-established \
   --file-locks --ext-unix-sk

Back to terminal 1:

...
Killed # This is normal - CRIU dump has saved and terminated the process

Back to terminal 2, lets restore it:

$ sudo /usr/local/sbin/criu restore  -L /usr/local/lib/criu/ -vvv \
   -o restore.log --shell-job --link-remap --tcp-established --file-locks
   --ext-unix-sk
Subtest busy-client-content: SUCCESS (10.739s)

And that is it. Client which was busy looping submitting a SDMA_NOP IB
was successfuly checkpointed and restored to completion. It both ran for
the remainder of the indented duration and we checked buffer content was
as expected at the end.

Regards,

Tvrtko

> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, October 23, 2026 10:50 AM
> To: igt-dev@lists.freedesktop.org
> Cc: Francis, David; Tvrtko Ursulin
> Subject: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases
>
> Add a new test with some basic test cases to aid and verifiy the
> development of amdgpu CRIU plugin and respecitve kernel interfaces.
>
> Subtests are laid out in the increasing order of complexity.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   tests/amdgpu/amd_criu.c  | 123 +++++++++++++++++++++++++++++++++++++++
>   tests/amdgpu/meson.build |   1 +
>   2 files changed, 124 insertions(+)
>   create mode 100644 tests/amdgpu/amd_criu.c
>
> diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
> new file mode 100644
> index 000000000000..453c53d9a7df
> --- /dev/null
> +++ b/tests/amdgpu/amd_criu.c
> @@ -0,0 +1,123 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright (c) 2026 Valve Corporation
> + */
> +
> +#include "igt.h"
> +#include "drmtest.h"
> +
> +#include <amdgpu.h>
> +#include <amdgpu_drm.h>
> +
> +static void wait_checkpoint(void)
> +{
> +       igt_info("Waiting for checkpoint or key...\n");
> +       getchar();
> +}
> +
> +#define BUFFER_SIZE    4096
> +
> +#define CREATE_BO      (1 << 0)
> +#define MAP_BO         (1 << 1)
> +#define MMAP_BO                (1 << 2)
> +#define DO_FORK                (1 << 3)
> +
> +static void basic(amdgpu_device_handle dev, unsigned int flags)
> +{
> +       amdgpu_bo_handle bo;
> +       amdgpu_va_handle va;
> +       uint64_t gva;
> +       void *addr;
> +       int ret;
> +
> +       if (flags & CREATE_BO) {
> +               struct amdgpu_bo_alloc_request alloc =3D {
> +                       .alloc_size =3D BUFFER_SIZE,
> +                       .preferred_heap =3D AMDGPU_GEM_DOMAIN_GTT,
> +               };
> +               ret =3D amdgpu_bo_alloc(dev, &alloc, &bo);
> +               igt_assert_eq(ret, 0);
> +       }
> +
> +       if (flags & MAP_BO) {
> +               ret =3D amdgpu_va_range_alloc(dev, amdgpu_gpu_va_range_ge=
neral,
> +                                           BUFFER_SIZE, 0, 0, &gva, &va,=
 0);
> +               igt_assert_eq(ret, 0);
> +
> +               ret =3D amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0,
> +                                     AMDGPU_VA_OP_MAP);
> +               igt_assert_eq(ret, 0);
> +       }
> +
> +       if (flags & MMAP_BO) {
> +               ret =3D amdgpu_bo_cpu_map(bo, &addr);
> +               igt_assert_eq(ret, 0);
> +       }
> +
> +       if (flags & DO_FORK) {
> +               struct igt_helper_process child =3D {};
> +
> +               igt_fork_helper(&child)
> +                       wait_checkpoint();
> +
> +               igt_wait_helper(&child);
> +       } else {
> +               wait_checkpoint();
> +       }
> +
> +       if (flags & MMAP_BO)
> +               amdgpu_bo_cpu_unmap(bo);
> +
> +       if (flags & MAP_BO) {
> +               amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0, AMDGPU_VA_OP_=
UNMAP);
> +               amdgpu_va_range_free(va);
> +       }
> +
> +       if (flags & CREATE_BO)
> +               amdgpu_bo_free(bo);
> +}
> +
> +int igt_main()
> +{
> +       amdgpu_device_handle dev;
> +       int fd =3D -1;
> +
> +       igt_fixture() {
> +               uint32_t major, minor;
> +               int err;
> +
> +               fd =3D drm_open_driver_render(DRIVER_AMDGPU);
> +
> +               err =3D amdgpu_device_initialize(fd, &major, &minor, &dev=
);
> +               igt_require(err =3D=3D 0);
> +       }
> +
> +       igt_describe("Open render node and initialize libdrm only");
> +       igt_subtest("open")
> +               basic(dev, 0);
> +
> +       igt_describe("Create one buffer object");
> +       igt_subtest("one-bo")
> +               basic(dev, CREATE_BO);
> +
> +       igt_describe("Map one buffer object");
> +       igt_subtest("map-one")
> +               basic(dev, CREATE_BO | MAP_BO);
> +
> +       igt_describe("Mmap one buffer object");
> +       igt_subtest("mmap-one")
> +               basic(dev, CREATE_BO | MMAP_BO);
> +
> +       igt_describe("Map and mmap one buffer object");
> +       igt_subtest("map-and-mmap-one")
> +               basic(dev, CREATE_BO | MAP_BO | MMAP_BO);
> +
> +       igt_describe("Map and mmap one buffer object, then fork");
> +       igt_subtest("map-mmap-fork")
> +               basic(dev, CREATE_BO | MAP_BO | MMAP_BO | DO_FORK);
> +
> +       igt_fixture() {
> +               amdgpu_device_deinitialize(dev);
> +               drm_close_driver(fd);
> +       }
> +}
> diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
> index a915cf66a268..aa8a80354898 100644
> --- a/tests/amdgpu/meson.build
> +++ b/tests/amdgpu/meson.build
> @@ -12,6 +12,7 @@ if libdrm_amdgpu.found()
>                            'amd_color',
>                            'amd_cross_gpu_sync',
>                            'amd_cp_dma_misc',
> +                         'amd_criu',
>                            'amd_cs_nop',
>                            'amd_cursor_overlay',
>                            'amd_deadlock',
> --
> 2.56.0
>

