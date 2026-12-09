Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92E0606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 22:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OR78oSjK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1452E10E255;
	Wed,  9 Dec 2026 22:41:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDA9F112731
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 22:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796855988; x=1828391988;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=d9zhum1vwSVc1eytfKaSTJLrUyv1Y0mZvNr+F0iRepo=;
 b=OR78oSjKPd5G4Z7jTpzUoJfn+qg6BNEmC5X8+WXxzMV5IMzC8AWTmSjE
 POy00MPCty6kyn5RcnpWYsARt42nine7kJ3FzC2mGtaEstDO52IKYbZCq
 0mR0tiWNoHxtn9zjjg02SrVjGInxkpyjNZAArabZ4w2eW0Bk5CeyYrCUQ
 2YZFIcIuTOvDluMbX70GNdIo5UjeDCu87SsMqFEci033ZTZMWnifvw0fO
 j1pkMI9UaBdz3Zg23JYCqWb/162jlOantms8aTPXSFHBmFljoIpmOQ3y+
 mx4NPAaX+89VQb3P7fj4+AV0m2BkIyMA+aXtHS/RoZvQ4Oi94B8UzWi5G w==;
X-CSE-ConnectionGUID: DpLEqYH5RkmhXTmdaJuvOQ==
X-CSE-MsgGUID: kfhog1ObSBiJIDI0dYLFBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5868997"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5868997"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:39:42 -0800
X-CSE-ConnectionGUID: elHKktnwSIaPNDNItzfoOw==
X-CSE-MsgGUID: p2wtKKgLTbOPyTwQJoRLsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15310595"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:39:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:39:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:39:42 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.2) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:39:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tH5MZLvXJprcdTh8/Z1qlwiUHtnBVG4V798AiI/vqKxLL3A3KevKHxTU4Mnmq57d8Vn21iBF2b+Y26bo4npgLHWxzgIlLiwD8/pUgjawpYPN+6OGt6bSdHnHt36okjRABv34XmdTSeTo5dFK9tnQ+n3jKvyOA4/DMMQU9EuRE5AyQw6PB2CVUuzhHz6HAPrIVO61YrB20US+b/SXZMwntzPHJBoh+SeRQVZwUyhqa+tUU/q+3oxcbRoO3L0nu891MOF0ds1IftlUku/R8PnMEJgOsYPirhAh9hUbtP2jRt9/rJBmUZJeUumrF7bLwNMNTQXFuDgLNdN1ZTN/hN6bKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d9zhum1vwSVc1eytfKaSTJLrUyv1Y0mZvNr+F0iRepo=;
 b=HYVJp7VD4MgyF4hTYXcF9xD7KfIogLJXlFPuoYt9MthhvB6kfIqbmOyXgg10ceNoHKIz9mGNKVJnlfDnM9M0nLb1yT0X1rBa9b+UoBzXfCsNHcE1NYRVa9W2ZBjNCcPap3G/b5rDF6vNh4sIuS+TUrEkphZS7R6+TDeH8+NlmY4Dg954WeNyRSPg2QD6CFvp1vDOS9LpWTtCWT1OCoEHEp6Vv86PFI8a7LBAedhZb/iwzn6Ojrlv8GUjzlVdBrNSF55JovJReVHLJ5uFrdPBiHk6QeDwAgm1vK5cHU6TJTEZLlXFgTYQ2gtJ/hTQRj/Mro6HjYUtFCljl6i/WmGR+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM6PR11MB4595.namprd11.prod.outlook.com (2603:10b6:5:2ac::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 22:39:37 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:39:36 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t 2/2] tests/intel/xe_query: Add query-workarounds
Date: Wed,  9 Dec 2026 17:39:19 -0500
Message-ID: <0dcc30db45eabe6b3b7b311f6fcfa70022c6b2ba.1796855763.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796855763.git.rodrigo.vivi@intel.com>
References: <cover.1796855763.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0068.namprd05.prod.outlook.com
 (2603:10b6:a03:332::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM6PR11MB4595:EE_
X-MS-Office365-Filtering-Correlation-Id: c5c69b81-2770-44e8-d348-08df56454db8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|6133799003|22082099003|18002099003|260925022911599003|10067099003|260925021911599003|260925021311599003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 6eT4R6grvGPEhLukd3sCGnNzBAskmQZHzBWkAWf1KYWiF1euypcz0zrflUKx4rgqNNW/cbtggZFzFXwwBzXtFGbhGOQvDjBMisRkl7Um29jH9fTxHn7fy9LMmzh1XKot2NuxjdN6xB+l1tUpXGFhcf/ytPm45aZBOFVHPMfj0k4qI+hmpJOpTnUpT0kLVnV8tUI0KNNFbJWf/MifdDIrbjNI5c6uZWxzdt9eRNqSnAgOMV1K1ZDfhrZFgYeHtHVwcY+UTSUQYY8TNL+zrW/isxFAozIcWDE44C4DbWVximm3/3+uZeXzrF9++JGvNhSgDoOuGBxjjTqeVjW+upVCUuTt73TZQbIt8uWQpr4mQ7rXr3Y2wrz0+FWt36EVmBZXxN/h9t+szMlZtNttYL5XxJ7Ay4v2vndgSYQINDkYeh5mFcOPaZ9LnuvjQ7buudWy9aewgQ6U+hjZV68sj1wjVz7KscFNMTxzjcQRYkD05gUKKR6Vl7j2gTNhp5+6TX/caec18CF+Bx2pzQSHM6qLfcFtNLuqL+/m+2IgS8lTGae8Ch0AQiJAKYluGxxvzkb45Vb+9E55YSXbwKN/yVWvncA3V4BUC5+u9Ro3Z2cj53PTJnBClVDB8SJtfYkndZZ6XKi7SgOB8vNLYT5Su7gcLqpguCbzFx9lKDlvZHyZFqY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(260925022911599003)(10067099003)(260925021911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/CYSfGPKKrmbBEFs0pHy6bNkZUvarfozhKkMtxujFmEwbjKjka+6qixr69xf?=
 =?us-ascii?Q?wZ6LQ2NkljkOdfAaCI4tsi0ACBRkdhMoyHWqsuvrBUV8aAFJdN5KiAdlqEok?=
 =?us-ascii?Q?aExpXa6eeKcKxPDzx/DW1fh3rIHgSXxc1DCEMjiGSvb0cs6445ywaZesqMQG?=
 =?us-ascii?Q?Dl9kSaMl7Rq2qbrFkXNkhFww8bjUVPYMgOg2DLvxMnfo2lP4x4lBTA3DOekw?=
 =?us-ascii?Q?lFgrDTmJuzIwYS/uGBAzdPBTymNpI5CxUHDaykMbjjZq4kdfUY8V0ZzHs/37?=
 =?us-ascii?Q?UMBNkXEfcT40USpPk8qfrRnS4HSGWnfdpnBlVyViiQJ0xKWB63BndRr3FQ0e?=
 =?us-ascii?Q?4QB17y7Rlrhno6f4JyGRIk45FTn+3XTnT08XdR2ztNtX5vVTJfyz4FmthhbJ?=
 =?us-ascii?Q?qv1+H0EWWsgAM2UwJJj1LxNopWAA5J+AGpoersUuoVkaSCtobGzH7EVcFe1x?=
 =?us-ascii?Q?GWMPqpBRlBBD9gJhILOKhnUYjr7Z/f601+m+YMYko+ssbiHCtGOm929iVPLo?=
 =?us-ascii?Q?QhPjvCyVd0CZerx38dxHSM6cykOVrnDfAwmjBTSVsE8rwvF0+/o0OArcIVYb?=
 =?us-ascii?Q?Ms+uq8pK8TWJjf2jI9dtb+q1jbFq95x2RAmivrt40Wl15+ZkUApKCcxjqNFN?=
 =?us-ascii?Q?AEpjDCj/i37YJYMs2c2h4EOBZAZOSCxRhgqoG/o9d61RXMdrzO1EuM2Oherw?=
 =?us-ascii?Q?bhkus6cEc4jJmDIgaRolsGluwtQtAZ4uk89BHwC/VtMJkAbo7yhzk5sotBfb?=
 =?us-ascii?Q?XlcqcI7YzoSLiQynQGczPX1kwgHFL5FUrgh7iUVg7wb4botO0nDlmCKQmsfQ?=
 =?us-ascii?Q?vnRn2uAELI9JjMcUTEZAxucqImwDN9gc44TiIza6hdIiY9r/f8UC3RfFUGVT?=
 =?us-ascii?Q?cc/nSu8q/eo1D8AnynljaOUp3I9ORwymg7IBPVIrkrD6wbmAsk3A4vAl5t5k?=
 =?us-ascii?Q?mvTwspn2zZJ5d0imLo5FKNRxs5Qcg75lJfptVOZC7yQ1QDhiYcR6Ljo2gdl1?=
 =?us-ascii?Q?+bvEvTVP3q98LUVlhs7GVS6ZybV3GC9BkBhYZd5MPAHcSUZawYFbHJerMdGM?=
 =?us-ascii?Q?HpwGT64RLA7aRdKF9yZNl1A7H6IChMrVaPgdj/8kq4Q1+o/gNzBGEg/tUA7g?=
 =?us-ascii?Q?20r0sOVUJ7XrHyQvXj3bpnjx6hWoRkPCInOybuktcKLB+7kq4UFTcLfkX7Qd?=
 =?us-ascii?Q?/qBJuRR8CJIQssUutVLHEOr9DuloD4LUJ/GRCu0gnA6M4UhotubNhEY5CzQn?=
 =?us-ascii?Q?8vbu0/iJ4PAuUZ6TTRaVEaeVNSsQMEhTHipiViaw2/lWYd/F61xefelidC4n?=
 =?us-ascii?Q?0lE17i8cYltIyaGo1ZaM24PtMZcaxqIeoLSbEpxf11g13IJnqJDbiaUSujoz?=
 =?us-ascii?Q?FqM0S43eyZWGuax46W9Z6YGRp/lS8ywYjVzFPNldrmDBX9HkC3A91Zip8P+k?=
 =?us-ascii?Q?lqnhJUJn3ClNfaoULc7ZerBJlUZ6InCM/gi7u2hT20z8t8vqeoNzj3ZaWAlq?=
 =?us-ascii?Q?PME/NP4wIUuOWJuiInLlcrmvLPjmRwbZ57XOrUHeELuHpRWuWHbAxSQM1USa?=
 =?us-ascii?Q?77NDUqDCFaVUCZyH8WDoGuuoqFlzTe8KD3ZB92M71Si0AoTlALIPfhjJatwX?=
 =?us-ascii?Q?+ilyRHfKAKtaJWsIw3xcpcj8//HIdM466N7d36x7rDK38nl6kAkE1dpaZu0o?=
 =?us-ascii?Q?wduyInUG4baBDoNebJy85ck4qGpVCM4aOShlVpIpKRMGGV9+NzKLD0w4QhaI?=
 =?us-ascii?Q?XwtOwKX2Sw=3D=3D?=
X-Exchange-RoutingPolicyChecked: Z5JbjcVnd3LE2axdisfDh5RXIRJ0QTfeuuYYNsqGssDyeRRodPoBKgkz+hyWONzxVBpSSbi7KwqqZzr/Njhl30fYTlfUMuedmwv6NxVfaesFBBj0f+ebKeHECLU2w+bcVTpTBa7GSd3dhXHOTgcAjGh7wh+8iBjp9dfFQyeP4BmcWo7XdjLdhDvAw42M/u0rkGYtLBIl17I43E6BeYbtzm3ZyI80KrLZhQ9s4FCF82ISDjAdGDpTMn3o5NPpQhnA4PVCumRTxk9Fv556+3cFttQsWtO90spCkb03g/WwR6ks76HKJ6tYCG4FLFfiLTWPhVWypIzhVeJVGv5C+zcZrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c5c69b81-2770-44e8-d348-08df56454db8
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:39:36.9292 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xb9rSqsx63OcDz2Bqr6+S+p9dZhVtNb5jvuCOzkeRGBf0paahkQvmX1I++J6J5rQukBd+8aQRFQQ31izjW3Y/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4595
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check the new workarounds query against debugfs: every numeric ID in
debugfs must be in the query as applied by the kernel, and the other
way around. Also check the size, pad, flags, ordering and wrong size
handling.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 tests/intel/xe_query.c | 111 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 111 insertions(+)

diff --git a/tests/intel/xe_query.c b/tests/intel/xe_query.c
index b6db50b20..72bc2160d 100644
--- a/tests/intel/xe_query.c
+++ b/tests/intel/xe_query.c
@@ -15,6 +15,7 @@
 #include <string.h>
 
 #include "igt.h"
+#include "igt_sysfs.h"
 #include "linux_scaffold.h"
 #include "xe_drm.h"
 #include "xe/xe_ioctl.h"
@@ -1082,6 +1083,115 @@ static void test_query_pxp_status(int fd)
 	free(qpxp);
 }
 
+static int cmp_wa(const void *key, const void *elem)
+{
+	uint64_t id = *(const uint64_t *)key;
+	const struct drm_xe_workaround *wa = elem;
+
+	return (id > wa->id) - (id < wa->id);
+}
+
+static void check_wa_dump(char *dump, struct drm_xe_query_workarounds *was, bool *seen)
+{
+	char *line, *tok, *sl, *st;
+
+	for (line = strtok_r(dump, "\n", &sl); line; line = strtok_r(NULL, "\n", &sl)) {
+		if (*line != '\t')
+			continue;
+
+		for (tok = strtok_r(line, ",", &st); tok; tok = strtok_r(NULL, ",", &st)) {
+			const struct drm_xe_workaround *wa;
+			uint64_t id;
+
+			tok += strspn(tok, "\t ");
+			if (!*tok || tok[strspn(tok, "0123456789")])
+				continue;
+
+			id = strtoull(tok, NULL, 10);
+			wa = bsearch(&id, was->workarounds, was->num_workarounds,
+				     sizeof(*wa), cmp_wa);
+			igt_assert_f(wa && wa->flags & DRM_XE_WORKAROUND_FLAG_KMD,
+				     "%"PRIu64" in debugfs but not in query\n", id);
+			seen[wa - was->workarounds] = true;
+		}
+	}
+}
+
+/**
+ * SUBTEST: query-workarounds
+ * Description: Check the workarounds query matches the workarounds in debugfs.
+ * Test category: functionality test
+ *
+ * SUBTEST: multigpu-query-workarounds
+ * Mega feature: MultiGPU
+ * Description: Check the workarounds query matches debugfs for all Xe devices.
+ * Test category: functionality test
+ */
+static void test_query_workarounds(int fd)
+{
+	struct drm_xe_query_workarounds *was;
+	struct drm_xe_device_query query = {
+		.query = DRM_XE_DEVICE_QUERY_WORKAROUNDS,
+	};
+	char name[32], *dump;
+	int dir, gt, ret;
+	bool *seen;
+
+	errno = 0;
+	ret = igt_ioctl(fd, DRM_IOCTL_XE_DEVICE_QUERY, &query);
+	igt_require(errno != EINVAL);
+	igt_assert_eq(ret, 0);
+	igt_assert(query.size >= sizeof(*was));
+
+	was = malloc(query.size);
+	igt_assert(was);
+	query.data = to_user_pointer(was);
+
+	query.size--;
+	do_ioctl_err(fd, DRM_IOCTL_XE_DEVICE_QUERY, &query, EINVAL);
+	query.size++;
+
+	igt_assert_eq(igt_ioctl(fd, DRM_IOCTL_XE_DEVICE_QUERY, &query), 0);
+	igt_assert_eq(query.size, sizeof(*was) +
+		      was->num_workarounds * sizeof(was->workarounds[0]));
+	igt_assert_eq(was->pad, 0);
+	for (int i = 0; i < was->num_workarounds; i++) {
+		igt_assert(was->workarounds[i].flags);
+		igt_assert_eq(was->workarounds[i].pad, 0);
+		if (i)
+			igt_assert_lt_u64(was->workarounds[i - 1].id, was->workarounds[i].id);
+	}
+
+	dir = igt_debugfs_dir(fd);
+	igt_require(dir >= 0);
+
+	seen = calloc(was->num_workarounds, sizeof(*seen));
+	igt_assert(seen || !was->num_workarounds);
+
+	dump = igt_sysfs_get(dir, "workarounds");
+	igt_assert(dump);
+	check_wa_dump(dump, was, seen);
+	free(dump);
+
+	xe_for_each_gt(fd, gt) {
+		snprintf(name, sizeof(name), "gt%d/workarounds", gt);
+		dump = igt_sysfs_get(dir, name);
+		igt_assert(dump);
+		check_wa_dump(dump, was, seen);
+		free(dump);
+	}
+	close(dir);
+
+	for (int i = 0; i < was->num_workarounds; i++)
+		igt_assert_f(seen[i] || !(was->workarounds[i].flags & DRM_XE_WORKAROUND_FLAG_KMD),
+			     "%"PRIu64" in query but not in debugfs\n",
+			     (uint64_t)was->workarounds[i].id);
+
+	igt_info("%u workarounds\n", was->num_workarounds);
+	free(seen);
+	free(was);
+}
+
 int igt_main()
 {
 	const struct {
@@ -1100,6 +1210,7 @@ int igt_main()
 		{ "query-uc-fw-version-huc", test_query_uc_fw_version_huc },
 		{ "query-oa-units", test_query_oa_units },
 		{ "query-pxp-status", test_query_pxp_status },
+		{ "query-workarounds", test_query_workarounds },
 		{ "query-invalid-cs-cycles", test_engine_cycles_invalid },
 		{ "query-invalid-query", test_query_invalid_query },
 		{ "query-invalid-size", test_query_invalid_size },
-- 
2.56.0

