Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A74606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 19:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vKdciILN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07B5F10E7CF;
	Fri,  4 Dec 2026 19:37:18 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011006.outbound.protection.outlook.com
 [40.93.194.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72F4210E863
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 19:36:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iqnYEG9rOl2bJdY1OwvdhSwRPjNGbPcsO2lHp+uOqevFAiGxcXR1vfsUh5r+LeOIH177mMp87i4ntaTz0QyPa5j0KF8LRFydew0k8OqS3yfkXnwP34b+r9lb6J/lGiv6Pc1zzbcPskPY40RjjAjOzWsu4v5OVdCdCzZalgR0FKtWIrvN14kGatRm3F18qawWfHwGXc2X4oGlTnj6d6gb+J5H9Nc9km5+N7pvDuphWYIMETtRdZB8ra3K7E7i+n64C9/vZ6gAqtElzIVShFlckv7Z231RwEwqHu9wnol+raGucLLJAn9wS4L3yOPOp4Xt0HoqV8Ftl+mRfffvqQSM9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ViMsZJ6owihIQU0Q0S3/mVYBm1dRnxSQ8t7yNsNFUVw=;
 b=Dg7+bA7j5ZcL3URLwWA4FE4WdChR9ouMdTVJ/04hdzQcg9Fhzsv71r3SZwriDuLrUg28qisbCOBzK0Ad0YgLuY4yIRfTaPOogSpR98Up4H3k3FC0YOpD5QWzhG9DraseqBy7MrZchMEPAHPfUtVOoyhHlZHMszDZbnv8ZJx1xdxf4FJLe1jaEYRiqCKD8hCO4SVJTf02lL4+ZA6Cl4VsBxCE7yO/jpGKkS0vvk42T+QEbltab2nmLBm5sRtShyZCL1HTOUb4bNe3Z5bzc3USusjk3k6ycOhInYI0BJ5uYUQtBpeAMFe3cFEA0CXU0zeVbWLJT/y3Umfb72HAa/Dl9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ViMsZJ6owihIQU0Q0S3/mVYBm1dRnxSQ8t7yNsNFUVw=;
 b=vKdciILN39Tz36ZYhg7wS4N2FyOO6tOglqe0AzioN+WnJV5LSDWkGQ74Bsy+A8oa9zm8Wx+1LAeMaDFLzKO6mPMvPWaVVRjt+g46nQ1azoU6BJHIjDJb5lKmZD3m69Eu3wfOeuGVkSavCb/z6X+Obapa0vkl9E+Q/oAYfdBwV7o=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by DM4PR12MB6038.namprd12.prod.outlook.com
 (2603:10b6:8:ab::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:36:08 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:36:08 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases
Thread-Topic: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases
Thread-Index: AQHdYv3kheY8dAVlfUegrWJOZNjEArdL+ov+gADmDQCAAFPxh4AAUqDY
Date: Fri, 4 Dec 2026 19:36:08 +0000
Message-ID: <CHAPR12MB999247DBC53ECDA10C05A99B57EF4A2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-6-tvrtko.ursulin@igalia.com>
 <CHAPR12MB99924787C3868A45CABBC23EDCEF4B2@CHAPR12MB999247.namprd12.prod.outlook.com>
 <6049e88a-7051-47ad-91a1-232db42f74c8@igalia.com>
 <CHAPR12MB9992475853BE7A3A694D8FB07CEF4A2@CHAPR12MB999247.namprd12.prod.outlook.com>
In-Reply-To: <CHAPR12MB9992475853BE7A3A694D8FB07CEF4A2@CHAPR12MB999247.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-04T19:36:08.084Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|DM4PR12MB6038:EE_
x-ms-office365-filtering-correlation-id: e7a70fd2-1d69-476d-3b81-08df523dd868
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|38070700021|56012099006|260925021311599003|260925022911599003|261026121527099003|260925021911599003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|10067099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: EBZK+kX/nN3EpWyFPUVLxnFGATzNyGz6JKDQ/1xpBW32dT1GQ5xhpIcxe3LH0kWuMW/EAULjQPYKvTVyR0CNkOm2sx/h+YD8qfz66Ido0hAiY4uge4C51traurWv+pp8KAGZ0KdInq1NKowBloivfJj3TUsiMXZpYVOJ94ND/Bm99GeqOCZ+FdncLH0G5Y/5eZlEGJjcdictXaYLlZByalqR4Rh8053dY23NInGTy2G8Pq2BbYvpLVEcmJ4eZuy0QUytE2RD2iDeLrrNT8QmITbutmr/vB4iC1nzEgC+PcyLO055p+F3G6UDQjbMaKK5Ew4KKdBAQjRhDIrpVhlQx7/iq/SZP/VLWGaV/r6r2MSsmRyC5enH3adIWInn0w6xejk6FQt/W5r+vwj2RJbHmOCJEphpplr7xLwFleI3JjSun4Ljk7tMOzIA5htz829sDV8gCLFOJYNewJfci6e2kfrxtWMPc1h8MPk/iGfqS27V9Nlr/HCK2YMcmxdioNYFGcHPEUWKMx0flLE0TBUWtJrtstc2G1lfQG8296TTcJNJIFYomPEW4q/donpI0v+vq/AQOe1YvrjRTOEgyfHas2NxxEpCsBAUIVvaKayqPqYnS4wfkD7mPbGi/pomcDDmTuUHZBIEpKB+PBYynmom3Z/B8jsk5/lTBJHHe0DKa2bB7idnOxAmCuFK6qJ5B/yk2L6U3tm6GRo1lZwANAXadxFk/XTJteleUMc7cWTr8Kw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(260925021311599003)(260925022911599003)(261026121527099003)(260925021911599003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?l8/4MerfipMcPXl9nL4Z18pLaFFous76pEs1z0atETtEo8QU3e4Ma+SXgePR?=
 =?us-ascii?Q?im8OUNijNyPUnEK+WQLFNHG0s5/pmsy962Y1P/MHA2NXG2t8H2lbLMJva3kz?=
 =?us-ascii?Q?0aA+137EVFmNsmIZYVd1GUSMi8cjzBNcgGK2zudiMooaOrhLS9yUcY1ejI0q?=
 =?us-ascii?Q?94ijtv9uGlLHTMEwlU+bpC+PsqqibLoEP01G63gv39AcMzfrbtoCt/BlBHGv?=
 =?us-ascii?Q?+5uc1GYZ81WqBlgtyAwjAFm7Ss+qWsdZpZJCePuva3i/bSDT4gy50yP56nZY?=
 =?us-ascii?Q?Nge54e3XUjU/tcubXu6QBqedHDwkDs91R0V4ZurquSg0V0Dfoizrt6oRgVoc?=
 =?us-ascii?Q?uYsoEifOEfcHmh4OeLgBiHzLSsdjPVGlp7uhV901tJ6pWhySg1oTq2JEPkeB?=
 =?us-ascii?Q?87vIGHa16VNGktWad5AZtE5xZYPWtauu0fk0gVnJej/MBUQhDRs9+Pe6hBV+?=
 =?us-ascii?Q?ISZvfgzCeJPuPjX5WrSF3B6lN+QfA3NTFCaGUmLqo6cc/WkcZajB4GII+g8+?=
 =?us-ascii?Q?vjvIY1Zq66TEdA3W7ThioH+AEDBEQQkoq0dK9h1ub4WDzZefV6DlnM6teTAQ?=
 =?us-ascii?Q?jjsiWuVl73FYLaM8tIvP3uI4Az5gN+tGAtgC/G71MZulkrZcLNwr2bn4KnRp?=
 =?us-ascii?Q?VIJCEQGGo37Dtc5owPG4ywVUWOYdhy8Ok7IOcef3CP7zEvaO3wyFAq4sIrtd?=
 =?us-ascii?Q?/ivT5BlFqXiYgP89/ieuJYbPN281AsyeCoB0k9AvBcDd7QY66TsrsTfKctG7?=
 =?us-ascii?Q?KR7UVQ6X8zJmQDuh5kQQ0FaFkuaM2hjTYm2HfnPKhEDp+u+JULquFgfPvEk4?=
 =?us-ascii?Q?VkV7lxUXhU6mM+1EFUNyXV415OzAJ4VQJSxqdcq9ZEEs1LlR47dt1XaT/hzH?=
 =?us-ascii?Q?aiH7fB7joPlAciGgjWFM2m1Xu37J9EakvGRmB70XeskvIMoC561GVpRmIw+f?=
 =?us-ascii?Q?wdMbwiu9LOfaaeJLXENzeI+mRd4T98Gw1fpKs0M/uH6fBIIKJ0zCw4NDgCYG?=
 =?us-ascii?Q?IDwlFaTqqVOj3qvm4rJAkSX3joas1M63GzjabiriO3UNpffH2WeZv0H0636U?=
 =?us-ascii?Q?2D93YOPKXCnMpqZhMRAaHdEK1NZmBWP/jkU0FZWgoawiS0KBRAkVXy1QCRf6?=
 =?us-ascii?Q?NXHZy8nqZn3i4YS5+YOGwpadqscDvUVuRkcy5QZK4TAa5QtUyxrRypGDpxTp?=
 =?us-ascii?Q?IkxSrEpRt8fD2vboyR7Y8xcBpdNm703F8oUpszBAcANeFltbEBZAYtSnk+t6?=
 =?us-ascii?Q?caUuiWBTtZDVXWec4CImhKCRrALNlkAf3DSoNEQ65LgyjozA1lqqTiaksZcU?=
 =?us-ascii?Q?RQWJLyg1nQGRiNYBYx3oK5Rs01HSbuoFiR598a3ksGhJCeD1+f/bD7ZxZL5g?=
 =?us-ascii?Q?CNof3capBDbHYh9dTX18kdjw/CN8ya9ajyvzSvPNck5/X9ensKUgES3W1YxT?=
 =?us-ascii?Q?Dq89QtiknRbmk9ozOQIdYVJCYIF9rdTD5JAJ/bu9ytpLO/XUVIJ/IXS8u3+k?=
 =?us-ascii?Q?9na82WcpnXrFdZ88f7Gqcct19edT6k/HkrncZT2NaIhKaL5//eDPCu9a+KXX?=
 =?us-ascii?Q?a/m7g4hUQF3yI+h3AAwBSx36p69OrG0wUZpUbNFUVNsVkjRs0PHIj6WroM0Y?=
 =?us-ascii?Q?1W0ap+fiwsbUKIC9Ni8AGwi0zqUkv5z41ZrLYaCOvCKb0kGLGrwOr1FzLav9?=
 =?us-ascii?Q?+88LcpbPBxaw2xiQVDpo/LfN2fV0pEr81LE3fcYvA4MCUi9z?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7a70fd2-1d69-476d-3b81-08df523dd868
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:36:08.6934 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xN59LfyLpkmeqVzLI7mvJTmInk0BMv/lUqcpHGI3v2RSIKQec64hT3T0SyPa2sFU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6038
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

>+       if (flags & CREATE_BO)
>+               amdgpu_bo_free(bo);
Patch mostly looks good
I think it would be a good idea to check the return values on this and othe=
r close
/free operations that happen after checkpoint since if CRIU restored
them incorrectly failure of the free would indication of that

David Francis

________________________________________
From: Francis, David <David.Francis@amd.com>
Sent: Friday, December 4, 2026 9:40 AM
To: Tvrtko Ursulin; igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 05/10] tests/amd/criu: Add some basic test cases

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

