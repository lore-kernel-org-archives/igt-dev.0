Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D67606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5xsjPYa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DBA510E1EC;
	Tue,  1 Dec 2026 01:18:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7CBD10E1EC
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087672; x=1827623672;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=H2IJ8X7GPHEqbCXjR2kcNnzBPtDmU7VpIVvgwu5m1Wo=;
 b=F5xsjPYaU0SWy64xOJUv6Jk8vbSB+E8kHcNogmYKRmveTzJHn0UBtS6e
 WRjVMIppO5bB3gRjnorDEsIxfgwXKxB+u0hFozgtlCAL4M1LaHk+W5Wwg
 nhnPBGJDiyV9zoDgySUchsYxSkDxM8exMsG3FbynhqpQooXyaAvPqP3hE
 X/qLvYDiiaRtxiUXKenoJxWvI/BhS4zAH+9ui3qPbCaVVPxAkETpa7WwC
 AFFGpwXCYOCLe2PF/kTMNdkh144IAwo6c8SVVupzPKVThqv9MvPb1Uyt0
 FvE29rAP1Xw4rlqRbu7h9RbG8ecV3IULc7xRRyNSY5zmUgD8EoQaKm1vC Q==;
X-CSE-ConnectionGUID: OA3ZGd5IQpmOOyYwzJs43g==
X-CSE-MsgGUID: ChJSd+SRRuCu2bMsbN5mqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5008990"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5008990"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:30 -0800
X-CSE-ConnectionGUID: Fzs7ood2RAae3zsyMmUh1g==
X-CSE-MsgGUID: DvPsbapqS6yLXEONnvb9ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13218693"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:29 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:29 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:29 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m4PkK20hsDKX6ugFgt0qYS+UjXr84ZVIuDaZcE6pGZGltwYguef5hfuuJU2kuKLitbSt5uBwy3wGItHaOkdJWzKnfX4nawWVUbhoELZ375nWsY36it0AOy1m+TEwXDy6hKLwMTbLy6Wjm7uptAEY1tHoUK9btSBDQGfXk9rVf1tEh7w+DNFGx+XkXO36sD8Gkm5ANWcqsVmYRM6vew2FcA8AzEjEKS6po8WxnwS1JpK80ei6FKjPdCmcj9VzkeV0q8R/J6hfFEOQG/BCoYtr6sUlrTJc2pLdhnjqiA4IS+/2tpnKNgvlNdIp31yiXgE0C3pFKz7xxCAdT+v7pG2+xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H2IJ8X7GPHEqbCXjR2kcNnzBPtDmU7VpIVvgwu5m1Wo=;
 b=Z6ktkcSy6q31nQxMBkDLNgqvapUPWOl1hgVE8iVfMkZGVGx8+lQjOV2Npt7J0pgrKQqPWHya+0BmM60JlVQfPy9QASZRU7I0dswu1+dA/qjWaI5VQdyWas04JOsO0ZyuhecQ6fbtaHt4MVnfBUltkBXT6GuAsMMNzu/cymVDNsJ6KSVExnXwiFy9mUYAqMDnUiAna9jz92NTUfYdq1DVukt3a49tu28FVCoHQL/hufgmO7nho1fTY5q5yULVc2snaRX5SqW7Pl1dsW6Q+4+XvAJ5sOAV4WebBS3Jfcd51AvW3nyUtbtnTvW50kdFPJWNTk3obXfFl7olL/v6VerZCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:20 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:19 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Subject: [PATCH i-g-t v5 07/11] tools/drm_ras: Show and set telemetry fields
Date: Mon, 30 Nov 2026 20:14:02 -0500
Message-ID: <9e71dbd666b24f0612af711a812867221a380502.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0013.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: d5d07f1d-9b5e-41f1-f507-08df4f486d10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: z/44ziZ0iFF+0W66zZKkf0shZAooAHM54A0WX/EGcrx7X8NW5gise3JaKe9D6W18rQpNDZaExyhMTkm3uzDKOvfJiBj8CWoz5qyXVU0Gt3AllNqs/4uppa9n6+U1d6zXicx/RMMHbt5L+3w9CJUoSE8jAlbRcZa7/DZUaOdHRuzijkVlePKXrYLsgQ693p1lyGpM+mtyvelzs0Gmyj8TGo9VTcMr8CBrIqUyneVETeauXunVgQXJEqV4Gsepjfk0SFlTB2wvIf6jDwcmVI33jyn7KucChEamAgZayorpcSbOFnp7VkBgiKBtADA0avimcz6ygJHTuvBwxqSNu2sMdpQnfsTnbkRpNfLNg+Mi5axoug6NizvPh1HHHEvn7Ge7pFTvrgGmwP/FCbhKKFWC6WfhmrFa3C/0n+GpEHaJJK/12FCNGV+PBFb0aOUg/j+lXLHcobuyaLwJfZayyJjK3sBtbuuGuz7gVf8hQPbxyZqj00wIwcrSn7kGJMmXAxqhwAjQwbVijXy+usZWivMrApcTcQJPMaDSEsBEEtxApQSvMkNWfb1wSCYJG42BeiYjBaiSy5L4QW0yW+twJpl7xou1re1FlOh9FE7pgLNrm8pzuR96ykuWih60emUUtX/j6keYeE3+B9zoMUUPm9oXR8p3lAXOi0Lk+SHPN5howNA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+/f13Z9mqIgygYNdaAbAReJuPIjWGs25kbCcT7q8xaKmcEEICn+hQX/6RUTE?=
 =?us-ascii?Q?XjdiAVqhn2xAyNg+1mPNq1qn6q8/AkvEacfYen8bWYrfQz0d5liEyXfoqavB?=
 =?us-ascii?Q?AOsy368+/NaH+g8fuLa3u8qFAudjJSGRo9D28uu+6q0kbKDqRzTxwFKisPNt?=
 =?us-ascii?Q?vF8zdo9XxzXMv+oHDenfytnW/YNKFy6Ailtip7efi7DANkRpAyN47dRz+76I?=
 =?us-ascii?Q?4QA0EIrALOhj5HZMJe8pV0xmiFOOI/cVFQ7TnnysASdB13UVAEqZeYqkZCyC?=
 =?us-ascii?Q?XN1uLxsB8WuPKrMFQRG77EBGlPICD38ugTpmrUV8L/kyi+prUFNbakfBMy/H?=
 =?us-ascii?Q?s/XEtNNk4ErIkL2cuQfvrnftfrYS1E5DH2emtNdTYg5U698PDW0uLZXPB2Fr?=
 =?us-ascii?Q?f7J2EaitdwiiT4YHHpWEEhzTAC/LWvjdS0PHxGppKblK91IO70rKJ1w+sdPf?=
 =?us-ascii?Q?Bu+DoCyp6a5MqEB2DmJrUAJscJJqaimI7kHsBspZKAAU8zDFV/EmbA3VrWmN?=
 =?us-ascii?Q?RvYeHSV+P3kokjJ91kxbqL0h3zv0/gqzMH3H0THzQmpW5ohHIL6LhKNmwr/i?=
 =?us-ascii?Q?0CvR7b5yfDNqf05L9WZ2JX8Ocq7Wt7L6asG0gBHfLYc8QqNXWvzjxeb4WDTV?=
 =?us-ascii?Q?rdQpnVKgJjboMvKklWlAtvPEdtk+k8VKWINW+rDs5BAanBcOf619k2cEUHgj?=
 =?us-ascii?Q?MiAKoHBF6Muj1aMzw2WzSGR7NN+P+MZTYgGZLgO0uMYAGC42m/rdgJlnDm0d?=
 =?us-ascii?Q?jcZm48x/O4Y4SBXWbEGUmMejt2VcgMlribHiFwk2HfPhivTF6F3Flg4hwGMU?=
 =?us-ascii?Q?KXUJaI07icGP+PsaWcm8UDCIlPQAY4vp4QJDtAVjt2sNaAPuktjw7rGL7eo7?=
 =?us-ascii?Q?84+s2ar7Zbq65utufaNhrVKAuFV4Jqfx+2w++Pp0W7XdBSIJgUoGM5+djQqK?=
 =?us-ascii?Q?6iOJ3I6DyN81h1qqCSibA3r1Uf6b/mpRzQbRwtQQpTEtuEb3PJ8sc06cXlkl?=
 =?us-ascii?Q?UX0x9+QRYhrcijCzIDQqU/2gYbKMJlgUxZTvAYV/0SBSlBH2oo2pMb4WE4jo?=
 =?us-ascii?Q?FWvaekUvwQCnCSQjny76hw4TZ1Mp/wEHk2E/ALv/AoSzU7AxRFtVJlGHk5Qg?=
 =?us-ascii?Q?X2iLCkKHfBXup87m8BJ7ZuAurpQNaAxqhzqLBOY3gvNsFNFHJ7PTZ96cr8uv?=
 =?us-ascii?Q?hch2m7rRGOJmGbYIExABbuMO6PhzD/oZS0yjXkUMHoJbqsM5gQAm7s6hpFvL?=
 =?us-ascii?Q?SMm74m8gpeRIpYI4DPPEEczvthq1dTkBegP6c7Um2TEYT/5VWFczWmF7d5Ik?=
 =?us-ascii?Q?mOjR9rL9pLqnS5pKBvJyE1xh7CMvqd0vuqKGTes8wrTXBJC7QWt+EXY5W2OZ?=
 =?us-ascii?Q?lRqYA7TV3A3YSO2YKThyjzBrLLeRjSkgOqIDSPMlAnfeko6WcLNvPTOojIjf?=
 =?us-ascii?Q?5zD8rku1QIKH/+R/9oK1lJZGzZkYNHDVdQoF0zfhETIMJ9R0B/+KlxzTdUl9?=
 =?us-ascii?Q?++ub8o6ILa5eODPU6rRhqk5RP+76NdRfYMrp7dqPuNXGTampxo+pMYPdq3CH?=
 =?us-ascii?Q?0PVJSIRJDiu0H/Tv3PAQbC5XyrJe5uGfWezGfFkrs7v4FDzkofumN1d/X0zc?=
 =?us-ascii?Q?AUYxRx0NBw8MN/lpOPlERvcGwaSieDy7ownlB0TJq5WpjxvIci2xg8E9LBy8?=
 =?us-ascii?Q?pdMoNpClyZMeHLU8nNyAnYvLKehzvdQeDE1ZfjZFOQGCok37lyXJlnGF3pLS?=
 =?us-ascii?Q?EKS1Flrreg=3D=3D?=
X-Exchange-RoutingPolicyChecked: acDa+lodRibMDjAmk30b/XPSiI7dMqnhoma8Ot3nHGcPFOkgLtE5MVk+BafIJDLVk0SxpO1OqCYhSoRRGa4hqcdO0ecUilHFL39XViSwuKL9XIhsLH0djlaO3gUDwAelboxTdZr7fQ2+L0jb88GxMItzPHQBrzEXfNKgl4LIafvViIDxhS8Y3ga5+D0Qjg0FSEc4eyS6pQJ/6vwY8L/dX8SlIwLspYqwdBE2LitVaOn3TBVBpsiK3w4qxWTtF3WiWM3YhLcNgcHs+aUr3H0Egxvb2tB6aGF0nrUeMqWwDFNQLTKIOb7Fbg4kXoD74b4iDI459DTxWx+PEyJsj3Tscw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d5d07f1d-9b5e-41f1-f507-08df4f486d10
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:19.8827 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Roap6BPpq844u+/V8fhzLFNxggi+esa7XMl7tAj0p6G/xH0ThIsZ+hT70i4vBAF486uQYWp6NzO4CAH35LVFXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7374
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For telemetry nodes, show one line per field with its ID, name, access
mode and, for readable fields, its current value or the status reported
by the device. Add -s <field>=<value> to write a field:

  # drm_ras -n <node-id>
  # drm_ras -n <node-id> -s <field>=<value>

v3:
 - Align the field columns (Zack).
 - Return the error of a failed read, after listing all the fields (Zack).

Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Tested-by: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Reviewed-by: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 tools/drm_ras.c | 127 +++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 121 insertions(+), 6 deletions(-)

diff --git a/tools/drm_ras.c b/tools/drm_ras.c
index f70970319..bcb0558f1 100644
--- a/tools/drm_ras.c
+++ b/tools/drm_ras.c
@@ -5,6 +5,7 @@
 
 #include <errno.h>
 #include <getopt.h>
+#include <inttypes.h>
 #include <stdbool.h>
 #include <stdint.h>
 #include <stdio.h>
@@ -17,6 +18,7 @@
 
 static const char * const node_types[] = {
 	[DRM_RAS_NODE_TYPE_ERROR_COUNTER] = "error-counter",
+	[DRM_RAS_NODE_TYPE_TELEMETRY] = "telemetry",
 };
 
 #define name_of(names, i) \
@@ -41,6 +43,101 @@ static void print_error_counter(const struct igt_drm_ras_error_counter *counter,
 	printf("%u\t%s\t%u\n", counter->id, counter->name, counter->value);
 }
 
+struct telemetry_fields {
+	struct igt_drm_ras_telemetry_field *field;
+	int count;
+};
+
+static void add_telemetry_field(const struct igt_drm_ras_telemetry_field *field, void *data)
+{
+	struct telemetry_fields *fields = data;
+	struct igt_drm_ras_telemetry_field *f;
+
+	f = realloc(fields->field, (fields->count + 1) * sizeof(*f));
+	if (!f) {
+		perror("realloc");
+		exit(EXIT_FAILURE);
+	}
+
+	fields->field = f;
+	fields->field[fields->count++] = *field;
+}
+
+static const char *field_mode(uint64_t mode)
+{
+	bool read = mode & DRM_RAS_TELEMETRY_FIELD_MODE_READ;
+	bool write = mode & DRM_RAS_TELEMETRY_FIELD_MODE_WRITE;
+
+	return read && write ? "rw" : read ? "r" : write ? "w" : "-";
+}
+
+static int show_telemetry(struct igt_drm_ras_nl_context *ctx, uint32_t id)
+{
+	struct telemetry_fields fields = {};
+	int64_t value, status;
+	int i, len, width = 0;
+	int ret;
+
+	ret = igt_drm_ras_nl_list_telemetry_fields(ctx, id, add_telemetry_field, &fields);
+	if (ret)
+		goto out;
+
+	for (i = 0; i < fields.count; i++) {
+		len = strlen(fields.field[i].name);
+		if (len > width)
+			width = len;
+	}
+
+	for (i = 0; i < fields.count; i++) {
+		const struct igt_drm_ras_telemetry_field *f = &fields.field[i];
+		int err;
+
+		printf("%" PRIu64 "\t%-*s  %-2s", f->field, width, f->name, field_mode(f->mode));
+
+		if (f->mode & DRM_RAS_TELEMETRY_FIELD_MODE_READ) {
+			err = igt_drm_ras_nl_telemetry_get(ctx, id, f->field, &value, &status);
+			if (err) {
+				printf("  %s", strerror(-err));
+				ret = err;
+			} else if (status) {
+				printf("  status %" PRId64, status);
+			} else {
+				printf("  %" PRId64, value);
+			}
+		}
+
+		printf("\n");
+	}
+
+out:
+	free(fields.field);
+
+	return ret;
+}
+
+static int set_telemetry(struct igt_drm_ras_nl_context *ctx, uint32_t id, const char *arg)
+{
+	int64_t value, status;
+	uint64_t field;
+	char *end;
+	int ret;
+
+	field = strtoull(arg, &end, 0);
+	if (end == arg || *end != '=')
+		return -EINVAL;
+
+	arg = end + 1;
+	value = strtoll(arg, &end, 0);
+	if (end == arg || *end)
+		return -EINVAL;
+
+	ret = igt_drm_ras_nl_telemetry_set(ctx, id, field, value, &status);
+	if (!ret && status)
+		printf("status %" PRId64 "\n", status);
+
+	return ret;
+}
+
 static int show_node(struct igt_drm_ras_nl_context *ctx, uint32_t id)
 {
 	struct igt_drm_ras_node node = { .id = id };
@@ -55,6 +152,8 @@ static int show_node(struct igt_drm_ras_nl_context *ctx, uint32_t id)
 		return -ENOENT;
 	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
 		return igt_drm_ras_nl_list_error_counters(ctx, id, print_error_counter, NULL);
+	case DRM_RAS_NODE_TYPE_TELEMETRY:
+		return show_telemetry(ctx, id);
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -62,28 +161,35 @@ static int show_node(struct igt_drm_ras_nl_context *ctx, uint32_t id)
 
 static void usage(const char *name)
 {
-	printf("Usage: %s [-n <node-id>]\n"
+	printf("Usage: %s [-n <node-id> [-s <field>=<value>]]\n"
 	       "List the DRM RAS nodes, or show the content of one node.\n"
-	       "  -n, --node <node-id>  show the error counters of a node\n"
-	       "  -h, --help            show this help\n", name);
+	       "  -n, --node <node-id>         show the error counters or telemetry fields\n"
+	       "                               of a node\n"
+	       "  -s, --set <field>=<value>    write a telemetry field of the node\n"
+	       "  -h, --help                   show this help\n", name);
 }
 
 int main(int argc, char **argv)
 {
 	static const struct option opts[] = {
 		{ "node", required_argument, NULL, 'n' },
+		{ "set", required_argument, NULL, 's' },
 		{ "help", no_argument, NULL, 'h' },
 		{ }
 	};
 	struct igt_drm_ras_nl_context ctx;
+	const char *set = NULL;
 	long node = -1;
 	int c, ret;
 
-	while ((c = getopt_long(argc, argv, "n:h", opts, NULL)) != -1) {
+	while ((c = getopt_long(argc, argv, "n:s:h", opts, NULL)) != -1) {
 		switch (c) {
 		case 'n':
 			node = strtol(optarg, NULL, 0);
 			break;
+		case 's':
+			set = optarg;
+			break;
 		case 'h':
 			usage(argv[0]);
 			return EXIT_SUCCESS;
@@ -93,11 +199,20 @@ int main(int argc, char **argv)
 		}
 	}
 
+	if (set && node < 0) {
+		usage(argv[0]);
+		return EXIT_FAILURE;
+	}
+
 	if (igt_drm_ras_nl_init(&ctx))
 		return EXIT_FAILURE;
 
-	ret = node < 0 ? igt_drm_ras_nl_list_nodes(&ctx, print_node, NULL) :
-			 show_node(&ctx, node);
+	if (set)
+		ret = set_telemetry(&ctx, node, set);
+	else if (node < 0)
+		ret = igt_drm_ras_nl_list_nodes(&ctx, print_node, NULL);
+	else
+		ret = show_node(&ctx, node);
 	if (ret)
 		fprintf(stderr, "%s\n", strerror(-ret));
 	else if (ctx.dump_interrupted)
-- 
2.56.0

