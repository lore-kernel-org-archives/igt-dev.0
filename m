Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E37606A33E
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qbboI3wa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A02210F1CE;
	Mon,  7 Dec 2026 15:34:53 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013001.outbound.protection.outlook.com
 [40.93.196.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB5FC10F1CE
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 15:33:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uBeyuvSafahc0cMNr0G10JcJXyV4VLc6jVByGk2duURUXe9QXI5fDopV9T/1dspajF9KPdxr7d9cTRlVNvyZu0w0Tg8TE19c8RVS4XTM/xiS6ANj/a9ys6trucdkjQfPvLfRHQtj1G+fByDKC7T1TYn07PcnpK50o/n2iBJKDkzWfGt4ugGYstD+HfyauQBNSGEApk2R7cxlz+n4MBhZQ32OcczOIrZC7gwqkQWuRZ6g9xYzS2oo//26cYUj/cz3k/uFuU5UbSkGSiWR80pU60nlSXWTgTZ5AwqMbOz22tfkYPF2l7SdljKY9Nsim9beKWlkrN3yc/qWgetOSgaPCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gJsjDZ9LhKRm21LbdKZZIJylNV4xlNluQJzLUZRw7f0=;
 b=D8la1uwpow3iYik9pB+pbc521DOTDzVQj44cOGd9TN6MM+qkm9xUsPnd/bHZfzaKRv6b4BBEsQ7Oq74de8iWkHWwZqiOtamb9God9PTQL0ClBPYbx4D1Is4fbXJL+gqSKD5JTkqF7NzQtiJqHzqIM2S6DuB1d9GY7B/S9Y8BpiSAj6NZqMb77RObfoh9F/eWmQUhA7GBsryhQqHKopXxtuwBtvSFqQBxH6yS41bfE/6uRcN9FJUF854E2qSolFf94Hg+PdLPK5bDKiTeXRS8JKa9gCbr/v7G7rlxBcRi4SGCfH/EVHP0RvrAnZjMA8TR18kqv4Ghhi01BMkFoZYS2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gJsjDZ9LhKRm21LbdKZZIJylNV4xlNluQJzLUZRw7f0=;
 b=qbboI3waXbwUzG5xABIhKJoPCmdKHB/1CV+ic9HCL9HAV2SCyJZjJx4G2eFD5p+rVk5JYG8hnjtFnS+DERD6J9oyr4YfIcpUMyhhaDyLL334i4IniH1n9wCM+ex3vWTssIXOBF/5cVYs8hdHBEhYXlif30IbX+5wtdGbpAO9qxY=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by MW6PR12MB8835.namprd12.prod.outlook.com
 (2603:10b6:303:240::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:33:42 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:33:42 +0000
From: "Francis, David" <David.Francis@amd.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, Tvrtko
 Ursulin <tvrtko.ursulin@igalia.com>
Subject: Re: [PATCH v3] tests/amdgpu: Tests for amdgpu userq list and change
Thread-Topic: [PATCH v3] tests/amdgpu: Tests for amdgpu userq list and change
Thread-Index: AQHddgQeln6MjsccyUufCfFnmexvdLdR1DfH
Date: Mon, 7 Dec 2026 15:33:42 +0000
Message-ID: <CHAPR12MB99924717CD985FF56BDF4445C2EF572@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261116195250.1455010-1-David.Francis@amd.com>
In-Reply-To: <20261116195250.1455010-1-David.Francis@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T15:33:42.025Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|MW6PR12MB8835:EE_
x-ms-office365-filtering-correlation-id: ff993ea1-b62f-458b-2109-08df54777969
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: YxkfQj1mU1Vaqqei++3aMTSEesyDuLgbmO8sOwXcZ7YE7jolwHet1zemLgPftQZTSVL9/Qe19y+vx6u5XnKmm/sMAll3PhjHAcSukX/dmXWow7Kh/6OO8VbRX+x3nzbh/PhTgCLXVrKRIJNqhW46bNt0UTkN1YwCyEj1T/DuDMENavbTe74uIBu0faY833PAOvI4Rm2l8J9oM35Hbi2FmaCgOYcx6rbVj9aeonh5biglp29WGXq1j6sDqcQEgxUC0eZVdiDlhzEO+14D8PIglHUMMV6z/zrEhrCxwabCpGGoSy/u/52AD2a+/R7L/rSVqmXSgl8oTv4fo/39W04aCVGyopReEXGGTRAnqBYUr4AkafioRn4NpyAYJicJBh8oi5E+3VmpvEjapmgOClKthQtxJU19R6tRs0G0UF2jv+EHvKvIvFr22FTdSWx8qxPhCJQLlCr9PRafbRoy8qJ5sOKnfVykKWWdoRyo+XIqtZ7WWnciC943vZqr2jDHerUSfOEgh1V/jYQoUCrymO7oPp3eAnMB1ntU0vf/h4Wz3hDRuf6MNCIbaCNLmPabF0lKzVEz5wAY0YzNkdiEdF5rEizLFu0RR+pJ9ssOBpPnMKDgQRYs+jko7zmNxnijFdsKzByotzQUY9hfwTbw4zYoWoR1ANP9A5BuB4fUNCQsWJXF13N8hq4KPubnsGWG2bgsExSUeQHH8JlVqCwlcCwUGwGrYaNV9LljiLv9qb+JT9g=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?iH6gesBrrSGO/07vYYjzxefm4KNPbk5+NjD6TYzESUgWOMFj+FZ2pywx8IH9?=
 =?us-ascii?Q?nEd8+IbNPhXb4rvBhESeIGDhSIAxGhKGOxi+KrzcY+kFbafa5Nv5YV8t8sr9?=
 =?us-ascii?Q?CJ/XXzBFZOo9kJtPReRGjT7eZrt1LLYAVpmsyOZ6764Br5wAyEZ3UwZzp3oQ?=
 =?us-ascii?Q?ZMgv0PKq7ipW+Z85gbAY5uGrImiipdo5S5Sj4l4uOKJwH9XDzi0QuLz9MdgW?=
 =?us-ascii?Q?KLg/mAmTf65KpEAeNE7BcWjaHTAhbH/BcUk7NYnFGoOdjZiQzn45khkppeVg?=
 =?us-ascii?Q?Xc8KRUEF4M5GQRODILYwLMl1B82d26iXdwpN1NuOHZhC/q5fR5UV6vcjfKlF?=
 =?us-ascii?Q?CHKO4T98/Alm0g567QXaCkdDFxg7/FWPM5Ag6sxIcKep2C0VPK4aXz/MFGSt?=
 =?us-ascii?Q?w9PiBZen3z1YhVO4NoCHcQ3pnv441575dBIorTyd8CFyVmqx4FiDSO5WVB0D?=
 =?us-ascii?Q?98AXrVieFNauEszXsNwVM9H3jbnjW2jKGz6faDf8rodzMldE3e5S0t9se/WW?=
 =?us-ascii?Q?6LaC0HCgv42DXcAGycE1TA7akcO7yR1VPald2xEGCXDl47KRQnJAUITQ7Kaj?=
 =?us-ascii?Q?lstdLteIMofWB1Bx7bJ/WoFyxKmDqlgsMayoE64gSV2n/AGIYU9HcTsWFYYv?=
 =?us-ascii?Q?PDDbsg0dCFBgL3F6MIzlJb5w4Q8kGV5YTNv/NUyR/+qg5euyubWnJIOeHEJ/?=
 =?us-ascii?Q?nP1w2xtnyUNq3VFqf4n3HxirC/qJpiX1LqMmIIQgJESqJto9Q1WwW73NmSt/?=
 =?us-ascii?Q?iXhGRginFSwmUb0QUpoIt/QVoA4ONk+2tJnGjj8tUVf0Yed7OZBmQ5t25Vrc?=
 =?us-ascii?Q?w2lZ6QxBtI2miLf0yZJOJT0XJpFxTAZF7j2U3Wo6Er8TuF7eTWF1eBC4AjkO?=
 =?us-ascii?Q?8cW0KonKuOipVRX2F06ncMZURwXw22d2ighZpg7rukoaZ71Uo72Sv1Gj4krL?=
 =?us-ascii?Q?+NGAXb2tyQNLtF3EWlMaA0CJg9Ocnh23MP4XWD3p0p/zsG4cjsRw8oNqunvi?=
 =?us-ascii?Q?WF3gW3cugU55/g8bcwoPPV5ur8is5GXj5Vq1N4xcIvLs/P4Ekj/TjuHCzv+9?=
 =?us-ascii?Q?1X7T1673+vSvpW1/F/iIMesd4u8qkjo/W3EUG1xWMjfWe/QXDaYVdplOX0yJ?=
 =?us-ascii?Q?wUNinxojDOx2LZreEc6Xd1NIlI++B2ljAgKd46yieLK5qNbpSJnkWSKlNAyA?=
 =?us-ascii?Q?WnlJTNqbUK4KXoG6uuD2vA2s8ivgMkgu+lMChw9pDGRIF5hu8ZmMcZ9FpLgn?=
 =?us-ascii?Q?P8WfO9PEsAofM31rZrflQ149ulfKMsCj3cat+ujFq9eElx0jv2T2b8xGQ4CO?=
 =?us-ascii?Q?/+Oixr4H5hGIxJQ3YEjeXRr+VAR2rCVdrQk3asbyyOqT+t/o2Fb+V4/mBWms?=
 =?us-ascii?Q?pwXHbIkyehtavJXsf9MH7tn0pCnyJK1FZoHJdHXfMnwGkU/21aP4qOcmlC7h?=
 =?us-ascii?Q?290yjc3n76RSjtk9mIeTTfS4gphN3QM7MSVvbrwbdlK9T3OTchzmnXw8oS9P?=
 =?us-ascii?Q?adHkpYFwUY0rA3NC68twCobB8gqaxAFugmt8N4Cf07qgyupgA0UNhhwXR5JS?=
 =?us-ascii?Q?3Fh6pAb1bH4ZinJbhsdg10t5nIxH+xw6sYPd/LpWuX6+bm6R75HRhxOO8aYN?=
 =?us-ascii?Q?rsNBW9/nuWGO5R1uqn/peobqtAF5AhyM7MrjONWrXiQGJTizaONXw/SlX+vA?=
 =?us-ascii?Q?AxHk0tZU5QMuV8YBojImvdjYqCeFehJeBK1dry0imnk4tHjD?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff993ea1-b62f-458b-2109-08df54777969
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:33:42.3730 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ka+wq8Lu/AfSU0uE/ys5K9mRalfpTgXMmTNJtl+RfUiCiZCnIK+/IU84E4HHX6yr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8835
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

This has been up for a few weeks now without comment; may I request a revie=
w?

The kernel patches that these are the tests for have themselves been review=
ed.

David Francis

________________________________________
From: Francis, David <David.Francis@amd.com>
Sent: Monday, November 16, 2026 2:52 PM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David
Subject: [PATCH v3] tests/amdgpu: Tests for amdgpu userq list and change

Two new amdgpu userq interfaces are being added -
AMDGPU_USERQ_OP_LIST and AMDGPU_USERQ_OP_CHANGE_ID.

Add tests for edge cases and race conditions

v2: Various fixes and clarifications
v3: Use random for race thread; add tests for listing mixed queues

Signed-off-by: David Francis <David.Francis@amd.com>
---
 include/drm-uapi/amdgpu_drm.h |  58 ++-
 tests/amdgpu/amd_userq.c      | 691 ++++++++++++++++++++++++++++++++++
 tests/amdgpu/meson.build      |   1 +
 3 files changed, 748 insertions(+), 2 deletions(-)
 create mode 100644 tests/amdgpu/amd_userq.c

diff --git a/include/drm-uapi/amdgpu_drm.h b/include/drm-uapi/amdgpu_drm.h
index ca24519c7..fdbd4d39b 100644
--- a/include/drm-uapi/amdgpu_drm.h
+++ b/include/drm-uapi/amdgpu_drm.h
@@ -326,10 +326,13 @@ union drm_amdgpu_ctx {
 };

 /* user queue IOCTL operations */
-#define AMDGPU_USERQ_OP_CREATE 1
-#define AMDGPU_USERQ_OP_FREE   2
+#define AMDGPU_USERQ_OP_CREATE         1
+#define AMDGPU_USERQ_OP_FREE           2
+#define AMDGPU_USERQ_OP_LIST           3
+#define AMDGPU_USERQ_OP_CHANGE_ID      4

 /* queue priority levels */
+/* low < normal low < normal high < high */
 #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_MASK  0x3
 #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_SHIFT 0
 #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_NORMAL_LOW 0
@@ -365,6 +368,9 @@ struct drm_amdgpu_userq_in {
         * and doorbell_offset in the doorbell bo.
         */
        __u32   doorbell_offset;
+       /**
+        * @flags: flags used for queue parameters
+        */
        __u32 flags;
        /**
         * @queue_va: Virtual address of the GPU memory which holds the que=
ue
@@ -406,6 +412,15 @@ struct drm_amdgpu_userq_in {
        __u64 mqd_size;
 };

+struct drm_amdgpu_userq_change_id_in {
+       /** AMDGPU_USERQ_OP_CHANGE_ID */
+       __u32   op;
+       /** Queue id of some queue */
+       __u32   queue_id;
+       /** Queue id to change that queue to */
+       __u32   new_queue_id;
+};
+
 /* The structure to carry output of userqueue ops */
 struct drm_amdgpu_userq_out {
        /**
@@ -417,9 +432,48 @@ struct drm_amdgpu_userq_out {
        __u32 _pad;
 };

+struct drm_amdgpu_userq_list_entry {
+       /** Userspace pointer to buffer holding mqd */
+       __u64   mqd_data;
+       /**
+        *  In: Size of mqd_data user-allocated buffer.
+        *  Out: If mqd_data was insufficiently large, the
+        * size it needs to be.
+        */
+       __u32   mqd_size;
+
+       /** Definitions same as drm_amdgpu_userq_in */
+       __u32   queue_id;
+       __u32   ip_type;
+       __u32   doorbell_handle;
+       __u32   doorbell_offset;
+       __u32   flags;
+       __u64   queue_va;
+       __u64   queue_size;
+       __u64   rptr_va;
+       __u64   wptr_va;
+};
+
+struct drm_amdgpu_userq_list_in_out {
+       /**
+        * For operation AMDGPU_USERQ_OP_LIST: User will provide a buffer, =
which the
+        * driver will fill with information about all of that process's qu=
eues on this device.
+        */
+       /** AMDGPU_USERQ_OP_LIST */
+       __u32   op;
+       /** Size of entries buffer / Number of handles in process
+        * (if larger than size of buffer, must retry)
+        */
+       __u32   num_entries;
+       /* User pointer to array of drm_amdgpu_userq_list_entry */
+       __u64   entries;
+};
+
 union drm_amdgpu_userq {
        struct drm_amdgpu_userq_in in;
        struct drm_amdgpu_userq_out out;
+       struct drm_amdgpu_userq_change_id_in change_in;
+       struct drm_amdgpu_userq_list_in_out list_in_out;
 };

 /* GFX V11 IP specific MQD parameters */
diff --git a/tests/amdgpu/amd_userq.c b/tests/amdgpu/amd_userq.c
new file mode 100644
index 000000000..e781d64bd
--- /dev/null
+++ b/tests/amdgpu/amd_userq.c
@@ -0,0 +1,691 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ */
+
+#include "igt.h"
+#include <amdgpu_drm.h>
+#include <amdgpu.h>
+#include <time.h>
+#include <sys/ioctl.h>
+#include "lib/amdgpu/amd_ip_blocks.h"
+#include "lib/amdgpu/amd_memory.h"
+#include "lib/amdgpu/amd_PM4.h"
+#include "lib/amdgpu/compute_utils/amd_dispatch.h"
+#include "lib/amdgpu/compute_utils/amd_dispatch_helpers.h"
+#include "lib/amdgpu/shaders/amd_shaders.h"
+#include "lib/amdgpu/compute_utils/amd_shared_dispatch.h"
+
+#define RACE_DURATION_SEC 1
+
+static int amd_userq_change(int fd, uint32_t queue_id, uint32_t new_queue_=
id)
+{
+       union drm_amdgpu_userq userq =3D {0};
+
+       userq.change_in.op =3D AMDGPU_USERQ_OP_CHANGE_ID;
+       userq.change_in.queue_id =3D queue_id;
+       userq.change_in.new_queue_id =3D new_queue_id;
+
+       return ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+}
+
+static int amd_userq_free(int fd, uint32_t queue_id)
+{
+       union drm_amdgpu_userq userq =3D {0};
+
+       userq.in.op =3D AMDGPU_USERQ_OP_FREE;
+       userq.in.queue_id =3D queue_id;
+
+       return ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+}
+
+static void
+test_list_handles(amdgpu_device_handle device, int fd, const struct amdgpu=
_gpu_info *gpu_info, int *ip_types, int num_qs)
+{
+       const struct amdgpu_ip_block_version *compute_ip_block =3D get_ip_b=
lock(device, AMD_IP_COMPUTE);
+       const struct amdgpu_ip_block_version *gfx_ip_block =3D get_ip_block=
(device, AMD_IP_GFX);
+       const struct amdgpu_ip_block_version *sdma_ip_block =3D get_ip_bloc=
k(device, AMD_IP_DMA);
+       struct drm_amdgpu_userq_mqd_compute_gfx11 *compute_mqds;
+       struct drm_amdgpu_userq_mqd_gfx11 *gfx_mqds;
+       struct drm_amdgpu_userq_mqd_sdma_gfx11 *sdma_mqds;
+       struct drm_amdgpu_userq_list_entry *entries;
+       struct amdgpu_ring_context *ring_contexts;
+       union drm_amdgpu_userq userq;
+       int ret, i;
+
+       igt_assert(num_qs > 0);
+
+       ring_contexts =3D calloc(num_qs, sizeof(struct amdgpu_ring_context)=
);
+       igt_assert(ring_contexts);
+
+       entries =3D calloc(num_qs, sizeof(struct drm_amdgpu_userq_list_entr=
y));
+       igt_assert(entries);
+
+       /* Only a third of these will be used */
+       compute_mqds =3D calloc(num_qs, sizeof(struct drm_amdgpu_userq_mqd_=
compute_gfx11));
+       igt_assert(compute_mqds);
+       gfx_mqds =3D calloc(num_qs, sizeof(struct drm_amdgpu_userq_mqd_gfx1=
1));
+       igt_assert(gfx_mqds);
+       sdma_mqds =3D calloc(num_qs, sizeof(struct drm_amdgpu_userq_mqd_sdm=
a_gfx11));
+       igt_assert(sdma_mqds);
+
+       /* Create queues */
+       for (i =3D 0; i < num_qs; i++) {
+               igt_assert(ip_types[i] =3D=3D AMD_IP_COMPUTE || ip_types[i]=
 =3D=3D AMD_IP_GFX || ip_types[i] =3D=3D AMD_IP_DMA);
+
+               if (ip_types[i] =3D=3D AMD_IP_COMPUTE)
+                       compute_ip_block->funcs->userq_create(device, &ring=
_contexts[i], compute_ip_block->type);
+               else if (ip_types[i] =3D=3D AMD_IP_GFX)
+                       gfx_ip_block->funcs->userq_create(device, &ring_con=
texts[i], gfx_ip_block->type);
+               else if (ip_types[i] =3D=3D AMD_IP_DMA)
+                       sdma_ip_block->funcs->userq_create(device, &ring_co=
ntexts[i], sdma_ip_block->type);
+       }
+
+       /* List with num_entries less than number of queues, gives number o=
f queues */
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D 0;
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(userq.list_in_out.num_entries, num_qs);
+
+       /* List with correct number of entries but mqd size 0, gives mqd si=
ze */
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D num_qs;
+       userq.list_in_out.entries =3D (uint64_t)entries;
+       for (i =3D 0; i < num_qs; i++)
+               entries[i].mqd_size =3D 0;
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(userq.list_in_out.num_entries, num_qs);
+       for (i =3D 0; i < num_qs; i++) {
+               if (ip_types[i] =3D=3D AMD_IP_COMPUTE)
+                       igt_assert_eq(entries[i].mqd_size, sizeof(struct dr=
m_amdgpu_userq_mqd_compute_gfx11));
+               else if (ip_types[i] =3D=3D AMD_IP_GFX)
+                       igt_assert_eq(entries[i].mqd_size, sizeof(struct dr=
m_amdgpu_userq_mqd_gfx11));
+               else if (ip_types[i] =3D=3D AMD_IP_DMA)
+                       igt_assert_eq(entries[i].mqd_size, sizeof(struct dr=
m_amdgpu_userq_mqd_sdma_gfx11));
+       }
+
+       /* List with correct number of entries and mqd size, gives queue in=
formation */
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D num_qs;
+       userq.list_in_out.entries =3D (uint64_t)entries;
+       for (i =3D 0; i < num_qs; i++) {
+               if (ip_types[i] =3D=3D AMD_IP_COMPUTE) {
+                       entries[i].mqd_size =3D sizeof(struct drm_amdgpu_us=
erq_mqd_compute_gfx11);
+                       entries[i].mqd_data =3D (uint64_t)&compute_mqds[i];
+               } else if (ip_types[i] =3D=3D AMD_IP_GFX) {
+                       entries[i].mqd_size =3D sizeof(struct drm_amdgpu_us=
erq_mqd_gfx11);
+                       entries[i].mqd_data =3D (uint64_t)&gfx_mqds[i];
+               } else if (ip_types[i] =3D=3D AMD_IP_DMA) {
+                       entries[i].mqd_size =3D sizeof(struct drm_amdgpu_us=
erq_mqd_sdma_gfx11);
+                       entries[i].mqd_data =3D (uint64_t)&sdma_mqds[i];
+               }
+       }
+
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert_eq(ret, 0);
+
+       for (i =3D 0; i < num_qs; i++) {
+               igt_assert(entries[i].queue_id > 0);
+               igt_assert_eq(entries[i].ip_type, ip_types[i]);
+               igt_assert(entries[i].doorbell_handle > 0);
+               igt_assert_eq(entries[i].flags, 0);
+
+               igt_assert(entries[i].queue_va > 0);
+               igt_assert_eq(entries[i].queue_size, 0x100000);
+               igt_assert(entries[i].rptr_va > 0);
+               igt_assert(entries[i].wptr_va > 0);
+
+               if (ip_types[i] =3D=3D AMD_IP_COMPUTE) {
+                       igt_assert(compute_mqds[i].eop_va > 0);
+                       compute_ip_block->funcs->userq_destroy(device, &rin=
g_contexts[i], compute_ip_block->type);
+               } else if (ip_types[i] =3D=3D AMD_IP_GFX) {
+                       igt_assert(gfx_mqds[i].shadow_va > 0);
+                       igt_assert(gfx_mqds[i].csa_va > 0);
+                       gfx_ip_block->funcs->userq_destroy(device, &ring_co=
ntexts[i], gfx_ip_block->type);
+               } else if (ip_types[i] =3D=3D AMD_IP_DMA) {
+                       igt_assert(sdma_mqds[i].csa_va > 0);
+                       sdma_ip_block->funcs->userq_destroy(device, &ring_c=
ontexts[i], sdma_ip_block->type);
+               }
+       }
+
+       free(ring_contexts);
+       free(entries);
+       free(compute_mqds);
+       free(gfx_mqds);
+       free(sdma_mqds);
+}
+
+static void
+test_list_zero(amdgpu_device_handle device, int fd, const struct amdgpu_gp=
u_info *gpu_info)
+{
+       union drm_amdgpu_userq userq;
+       int ret;
+
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D 0;
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(userq.list_in_out.num_entries, 0);
+}
+
+static void
+test_list_bad_entries(amdgpu_device_handle device, int fd, const struct am=
dgpu_gpu_info *gpu_info, int ip_type)
+{
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dev=
ice, ip_type);
+       struct amdgpu_ring_context ring_context =3D {0};
+       union drm_amdgpu_userq userq;
+       int ret;
+
+       ip_block->funcs->userq_create(device, &ring_context, ip_block->type=
);
+
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D 0;
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(userq.list_in_out.num_entries, 1);
+
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D 1;
+       /* entries pointer is NULL, should EFAULT */
+       userq.list_in_out.entries =3D 0;
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert(ret !=3D 0);
+       igt_assert(errno =3D=3D EFAULT);
+
+       ip_block->funcs->userq_destroy(device, &ring_context, ip_block->typ=
e);
+}
+
+static void
+test_list_bad_mqd(amdgpu_device_handle device, int fd, const struct amdgpu=
_gpu_info *gpu_info, int ip_type)
+{
+
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dev=
ice, ip_type);
+       struct drm_amdgpu_userq_list_entry entry =3D {0};
+       struct amdgpu_ring_context ring_context =3D {0};
+       union drm_amdgpu_userq userq;
+       int ret;
+
+       ip_block->funcs->userq_create(device, &ring_context, ip_block->type=
);
+
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D 0;
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(userq.list_in_out.num_entries, 1);
+
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D 1;
+       userq.list_in_out.entries =3D (uint64_t)&entry;
+       entry.mqd_size =3D 0;
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert_eq(ret, 0);
+       igt_assert_eq(userq.list_in_out.num_entries, 1);
+       if (ip_type =3D=3D AMD_IP_COMPUTE)
+               igt_assert_eq(entry.mqd_size, sizeof(struct drm_amdgpu_user=
q_mqd_compute_gfx11));
+       else if (ip_type =3D=3D AMD_IP_GFX)
+               igt_assert_eq(entry.mqd_size, sizeof(struct drm_amdgpu_user=
q_mqd_gfx11));
+       else if (ip_type =3D=3D AMD_IP_DMA)
+               igt_assert_eq(entry.mqd_size, sizeof(struct drm_amdgpu_user=
q_mqd_sdma_gfx11));
+
+       userq.list_in_out.op =3D AMDGPU_USERQ_OP_LIST;
+       userq.list_in_out.num_entries =3D 1;
+       userq.list_in_out.entries =3D (uint64_t)&entry;
+       /* mqd pointer is NULL, should EFAULT */
+       entry.mqd_data =3D 0;
+
+       ret =3D ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+       igt_assert(ret !=3D 0);
+       igt_assert(errno =3D=3D EFAULT);
+
+       ip_block->funcs->userq_destroy(device, &ring_context, ip_block->typ=
e);
+}
+
+static void
+test_change_handle(amdgpu_device_handle device, int fd, const struct amdgp=
u_gpu_info *gpu_info, int ip_type)
+{
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dev=
ice, ip_type);
+       struct amdgpu_ring_context ring_context =3D {0};
+       int queue_id, new_queue_id, ret;
+
+       /* create a queue */
+       ip_block->funcs->userq_create(device, &ring_context, ip_block->type=
);
+
+       /* change its queue id */
+       queue_id =3D ring_context.queue_id;
+       new_queue_id =3D queue_id + 1;
+
+       ret =3D amd_userq_change(fd, queue_id, new_queue_id);
+       igt_assert_eq(ret, 0);
+
+       /* try to free with old queue id (should fail) */
+       ret =3D amd_userq_free(fd, queue_id);
+       igt_assert_neq(ret, 0);
+       igt_assert_eq(errno, ENOENT);
+
+       /* free with new queue id (should succeed) */
+       ret =3D amd_userq_free(fd, new_queue_id);
+       igt_assert_eq(ret, 0);
+}
+
+static void
+test_change_invalid_old(amdgpu_device_handle device, int fd, const struct =
amdgpu_gpu_info *gpu_info)
+{
+       int ret;
+
+       /* Attempt to change a queue that doesn't exist */
+       ret =3D amd_userq_change(fd, 0xDEAD, 0xBEEF);
+       igt_assert(ret !=3D 0);
+       igt_assert(errno =3D=3D EINVAL);
+}
+
+static void
+test_change_new_handle_occupied(amdgpu_device_handle device, int fd, const=
 struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dev=
ice, ip_type);
+       struct amdgpu_ring_context ring_context_1 =3D {0}, ring_context_2 =
=3D {0};
+       int queue_id_1, queue_id_2, ret;
+
+       ip_block->funcs->userq_create(device, &ring_context_1, ip_block->ty=
pe);
+
+       queue_id_1 =3D ring_context_1.queue_id;
+
+       ip_block->funcs->userq_create(device, &ring_context_2, ip_block->ty=
pe);
+
+       queue_id_2 =3D ring_context_2.queue_id;
+
+       /* Changing a queue to an id already in use gives EBUSY; both queue=
s should be unaffected */
+       ret =3D amd_userq_change(fd, queue_id_1, queue_id_2);
+       igt_assert(ret !=3D 0);
+       igt_assert(errno =3D=3D EBUSY);
+
+       ret =3D amd_userq_free(fd, queue_id_1);
+       igt_assert_eq(ret, 0);
+
+       ret =3D amd_userq_free(fd, queue_id_2);
+       igt_assert_eq(ret, 0);
+}
+
+static void
+test_change_new_handle_zero(amdgpu_device_handle device, int fd, const str=
uct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dev=
ice, ip_type);
+       struct amdgpu_ring_context ring_context =3D {0};
+       int queue_id, ret;
+
+       ip_block->funcs->userq_create(device, &ring_context, ip_block->type=
);
+
+       queue_id =3D ring_context.queue_id;
+
+       /* 0 is not a valid queue id */
+       ret =3D amd_userq_change(fd, queue_id, 0);
+       igt_assert(ret !=3D 0);
+       igt_assert(errno =3D=3D EINVAL);
+
+       ret =3D amd_userq_free(fd, queue_id);
+       igt_assert_eq(ret, 0);
+}
+
+static void
+test_change_new_handle_too_big(amdgpu_device_handle device, int fd, const =
struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dev=
ice, ip_type);
+       struct amdgpu_ring_context ring_context =3D {0};
+       int queue_id, ret;
+
+       ip_block->funcs->userq_create(device, &ring_context, ip_block->type=
);
+
+       queue_id =3D ring_context.queue_id;
+
+       /* The maximum queue ID is 512 */
+       ret =3D amd_userq_change(fd, queue_id, 10000);
+       igt_assert(ret !=3D 0);
+       igt_assert(errno =3D=3D EINVAL);
+
+       ret =3D amd_userq_free(fd, queue_id);
+       igt_assert_eq(ret, 0);
+}
+
+struct change_id_thread_data {
+       int fd;
+       uint32_t ids[4];
+       bool running;
+       int ip_type;
+       int unexpected_errno;
+       amdgpu_device_handle device;
+       pthread_barrier_t barrier;
+};
+
+static void set_up_context(struct change_id_thread_data *data, amdgpu_devi=
ce_handle device, int fd, int ip_type)
+{
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dev=
ice, ip_type);
+       struct amdgpu_ring_context *ring_context_1, *ring_context_2;
+
+       ring_context_1 =3D calloc(1, sizeof(*ring_context_1));
+       igt_assert(ring_context_1);
+
+       ip_block->funcs->userq_create(device, ring_context_1, ip_block->typ=
e);
+
+       data->ids[0] =3D ring_context_1->queue_id;
+
+       ring_context_2 =3D calloc(1, sizeof(*ring_context_2));
+       igt_assert(ring_context_2);
+
+       ip_block->funcs->userq_create(device, ring_context_2, ip_block->typ=
e);
+
+       data->ids[1] =3D ring_context_2->queue_id;
+
+       igt_assert(data->ids[0] !=3D 0);
+       igt_assert(data->ids[1] !=3D 0);
+
+       data->fd =3D fd;
+       data->ip_type =3D ip_type;
+       data->device =3D device;
+       data->ids[2] =3D max(data->ids[0], data->ids[1]) + 0x10;
+       data->ids[3] =3D max(data->ids[0], data->ids[1]) + 0x20;
+       data->unexpected_errno =3D 0;
+       __atomic_store_n(&data->running, true, __ATOMIC_RELEASE);
+
+       pthread_barrier_init(&data->barrier, NULL, 2);
+}
+
+static void *change_id_thread(void *arg)
+{
+       struct change_id_thread_data *data =3D arg;
+       uint32_t *h =3D data->ids;
+       int ret;
+
+       pthread_barrier_wait(&data->barrier);
+
+       while (__atomic_load_n(&data->running, __ATOMIC_ACQUIRE)) {
+               int from =3D h[rand() % 4];
+               int to =3D h[rand() % 4];
+
+               ret =3D amd_userq_change(data->fd, from, to);
+               /*
+                * Expected errors:
+                * - EINVAL: old id invalid
+                * - EBUSY: target id occupied
+                */
+               if (ret !=3D 0 && errno !=3D EINVAL && errno !=3D EBUSY && =
from !=3D to)
+                       data->unexpected_errno =3D errno;
+
+               sched_yield();
+       }
+
+       return NULL;
+}
+
+static void *close_recreate_thread(void *arg)
+{
+       struct change_id_thread_data *data =3D arg;
+       const struct amdgpu_ip_block_version *ip_block =3D get_ip_block(dat=
a->device, data->ip_type);
+       struct amdgpu_ring_context ring_context;
+       union drm_amdgpu_userq userq;
+       uint32_t *h =3D data->ids;
+       int id, ret, i =3D 0;
+
+       pthread_barrier_wait(&data->barrier);
+
+       while (__atomic_load_n(&data->running, __ATOMIC_ACQUIRE)) {
+               /* Close a queue; keep trying until success */
+               while (true) {
+                       memset(&userq, 0, sizeof(userq));
+                       ret =3D amd_userq_free(data->fd, h[i]);
+                       if (ret =3D=3D 0)
+                               break;
+
+                       i =3D (i + 1) % 4;
+
+                       if (!__atomic_load_n(&data->running, __ATOMIC_ACQUI=
RE))
+                               return NULL;
+               }
+
+               /* Create a queue */
+               memset(&ring_context, 0, sizeof(ring_context));
+
+               ip_block->funcs->userq_create(data->device, &ring_context, =
ip_block->type);
+
+               id =3D ring_context.queue_id;
+
+               /* If the opened id isn't one of the four ones being
+                * shuffled, change it in. Keep trying until success.
+                */
+               if (id !=3D h[0] && id !=3D h[1] && id !=3D h[2] && id !=3D=
 h[3]) {
+                       while (true) {
+                               memset(&userq, 0, sizeof(userq));
+
+                               ret =3D amd_userq_change(data->fd, id, h[i]=
);
+                               if (ret =3D=3D 0)
+                                       break;
+
+                               if (ret !=3D 0 && errno !=3D EINVAL && errn=
o !=3D EBUSY)
+                                       data->unexpected_errno =3D errno;
+
+                               i =3D (i + 1) % 4;
+
+                               if (!__atomic_load_n(&data->running, __ATOM=
IC_ACQUIRE))
+                                       return NULL;
+                       }
+               }
+
+               sched_yield();
+       }
+
+       return NULL;
+}
+
+static void test_race_change_change(amdgpu_device_handle device, int fd, i=
nt ip_type)
+{
+       pthread_t thread_change_1, thread_change_2;
+       struct change_id_thread_data data =3D {0};
+       int num_ids, ret;
+
+       set_up_context(&data, device, fd, ip_type);
+
+       /* Start both threads simultaneously */
+       igt_assert_eq(pthread_create(&thread_change_1, NULL, change_id_thre=
ad, &data), 0);
+       igt_assert_eq(pthread_create(&thread_change_2, NULL, change_id_thre=
ad, &data), 0);
+
+       /* Let them race */
+       sleep(RACE_DURATION_SEC);
+
+       __atomic_store_n(&data.running, false, __ATOMIC_RELEASE);
+       pthread_join(thread_change_1, NULL);
+       pthread_join(thread_change_2, NULL);
+
+       pthread_barrier_destroy(&data.barrier);
+
+       igt_assert_eq(data.unexpected_errno, 0);
+
+       /* Exactly two queues should still exist */
+       num_ids =3D 0;
+       for (int i =3D 0; i < 4; i++) {
+               ret =3D amd_userq_free(fd, data.ids[i]);
+
+               if (ret =3D=3D 0) {
+                       num_ids +=3D 1;
+               } else {
+                       igt_assert_eq(errno, ENOENT);
+               }
+       }
+       igt_assert_eq(num_ids, 2);
+}
+
+static void test_race_change_create_free(amdgpu_device_handle device, int =
fd, int ip_type)
+{
+       pthread_t thread_change, thread_close_create;
+       struct change_id_thread_data data =3D {0};
+       int num_ids, ret;
+
+       set_up_context(&data, device, fd, ip_type);
+
+       /* Start both threads simultaneously */
+       igt_assert_eq(pthread_create(&thread_change, NULL, change_id_thread=
, &data), 0);
+       igt_assert_eq(pthread_create(&thread_close_create, NULL, close_recr=
eate_thread, &data), 0);
+
+       /* Let them race */
+       sleep(RACE_DURATION_SEC);
+
+       __atomic_store_n(&data.running, false, __ATOMIC_RELEASE);
+       pthread_join(thread_change, NULL);
+       pthread_join(thread_close_create, NULL);
+
+       pthread_barrier_destroy(&data.barrier);
+
+       igt_assert_eq(data.unexpected_errno, 0);
+
+       /* Depending on where the close - open thread was when it exited, o=
ne or two queues may exist */
+       num_ids =3D 0;
+       for (int i =3D 0; i < 4; i++) {
+               ret =3D amd_userq_free(fd, data.ids[i]);
+
+               if (ret =3D=3D 0) {
+                       num_ids +=3D 1;
+               } else {
+                       igt_assert_eq(errno, ENOENT);
+               }
+       }
+       igt_assert(num_ids >=3D 1 && num_ids <=3D 2);
+}
+
+int igt_main()
+{
+       const char *env =3D getenv("AMDGPU_ENABLE_USERQTEST");
+       struct amdgpu_gpu_info gpu_info =3D {0};
+       bool userq_arr_cap[AMD_IP_MAX] =3D {0};
+       amdgpu_device_handle device;
+       int fd, r;
+
+       igt_fixture() {
+               uint32_t major, minor;
+               int err;
+
+               fd =3D drm_open_driver(DRIVER_AMDGPU);
+               err =3D amdgpu_device_initialize(fd, &major, &minor, &devic=
e);
+               igt_require(err =3D=3D 0);
+
+               r =3D amdgpu_query_gpu_info(device, &gpu_info);
+               igt_assert_eq(r, 0);
+
+               r =3D setup_amdgpu_ip_blocks(major, minor, &gpu_info, devic=
e);
+               igt_assert_eq(r, 0);
+
+               asic_userq_readiness(device, userq_arr_cap);
+
+               igt_require(env && atoi(env));
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for a single comp=
ute queue");
+       igt_subtest("userq-list-compute") {
+               int ip_types[] =3D {AMD_IP_COMPUTE};
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_list_handles(device, fd, &gpu_info, ip_types, 1);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for a single dma =
queue");
+       igt_subtest("userq-list-dma") {
+               int ip_types[] =3D {AMD_IP_DMA};
+               igt_require(userq_arr_cap[AMD_IP_DMA]);
+               test_list_handles(device, fd, &gpu_info, ip_types, 1);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for a single gfx =
queue");
+       igt_subtest("userq-list-gfx") {
+               int ip_types[] =3D {AMD_IP_GFX};
+               igt_require(userq_arr_cap[AMD_IP_GFX]);
+               test_list_handles(device, fd, &gpu_info, ip_types, 1);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for four compute =
queues");
+       igt_subtest("userq-list-compute-multiple") {
+               int ip_types[] =3D {AMD_IP_COMPUTE, AMD_IP_COMPUTE, AMD_IP_=
COMPUTE, AMD_IP_COMPUTE};
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_list_handles(device, fd, &gpu_info, ip_types, 4);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for four dma queu=
es");
+       igt_subtest("userq-list-dma-multiple") {
+               int ip_types[] =3D {AMD_IP_DMA, AMD_IP_DMA, AMD_IP_DMA, AMD=
_IP_DMA};
+               igt_require(userq_arr_cap[AMD_IP_DMA]);
+               test_list_handles(device, fd, &gpu_info, ip_types, 4);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for four gfx queu=
es");
+       igt_subtest("userq-list-gfx-multiple") {
+               int ip_types[] =3D {AMD_IP_GFX, AMD_IP_GFX, AMD_IP_GFX, AMD=
_IP_GFX};
+               igt_require(userq_arr_cap[AMD_IP_GFX]);
+               test_list_handles(device, fd, &gpu_info, ip_types, 4);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for three queues =
of different types");
+       igt_subtest("userq-list-mixed-multiple") {
+               int ip_types[] =3D {AMD_IP_GFX, AMD_IP_DMA, AMD_IP_COMPUTE}=
;
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               igt_require(userq_arr_cap[AMD_IP_DMA]);
+               igt_require(userq_arr_cap[AMD_IP_GFX]);
+               test_list_handles(device, fd, &gpu_info, ip_types, 3);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST success case for no queues at =
all");
+       igt_subtest("userq-list-zero")
+               test_list_zero(device, fd, &gpu_info);
+
+       igt_describe("Test AMDGPU_USERQ_LIST fail case where user entries a=
llocation is invalid");
+       igt_subtest("userq-list-bad-entries") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_list_bad_entries(device, fd, &gpu_info, AMD_IP_COMPUTE=
);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_LIST fail case where user mqd alloc=
ation is invalid");
+       igt_subtest("userq-list-bad-mqd") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_list_bad_mqd(device, fd, &gpu_info, AMD_IP_COMPUTE);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_CHANGE_ID for a single compute queu=
e");
+       igt_subtest("userq-change-compute") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_change_handle(device, fd, &gpu_info, AMD_IP_COMPUTE);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_CHANGE_ID fail case for changing a =
nonexistent queue");
+       igt_subtest("userq-change-invalid-old")
+               test_change_invalid_old(device, fd, &gpu_info);
+
+       igt_describe("Test AMDGPU_USERQ_CHANGE_ID failure changing to a new=
 handle in use");
+       igt_subtest("userq-change-new-handle-occupied") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_change_new_handle_occupied(device, fd, &gpu_info, AMD_=
IP_COMPUTE);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_CHANGE_ID changing a handle to zero=
");
+       igt_subtest("userq-change-new-handle-zero") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_change_new_handle_zero(device, fd, &gpu_info, AMD_IP_C=
OMPUTE);
+       }
+
+       igt_describe("Test AMDGPU_USERQ_CHANGE_ID changing a handle to a va=
lue greater than the maximum queue id");
+       igt_subtest("userq-change-new-handle-too-big") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_change_new_handle_too_big(device, fd, &gpu_info, AMD_I=
P_COMPUTE);
+       }
+
+       igt_describe("Race condition test: AMDGPU_USERQ_CHANGE_ID vs itself=
");
+       igt_subtest("userq-race-change-change") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_race_change_change(device, fd, AMD_IP_COMPUTE);
+       }
+
+       igt_describe("Race condition test: AMDGPU_USERQ_CHANGE_ID vs create=
 / free queues");
+       igt_subtest("userq-race-change-create-free") {
+               igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+               test_race_change_create_free(device, fd, AMD_IP_COMPUTE);
+       }
+
+       igt_fixture() {
+               amdgpu_device_deinitialize(device);
+               drm_close_driver(fd);
+       }
+}
\ No newline at end of file
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index 08206f8c8..24f7a3ba0 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -41,6 +41,7 @@ if libdrm_amdgpu.found()
                          'amd_ras',
                          'amd_replay',
                          'amd_security',
+                         'amd_userq',
                          'amd_uvd_dec',
                          'amd_uvd_enc',
                          'amd_vce_enc',
--
2.34.1

