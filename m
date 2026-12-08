Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C5E606A333
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bUUo1kKj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFAA010E716;
	Tue,  8 Dec 2026 13:09:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C05D910FA0F
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735318; x=1828271318;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=WiirNnI53jwUPUaFejseMw4B6ZxmAVPTnth0IRVPNTA=;
 b=bUUo1kKj4t55Q9/biK8Beb9vnvD4Oof3p5aypAyIqT9Ni7pwOBKinZBL
 15BO5cYplgEwLTSNf10sdaE0Q+t4vU5/DzWzEIB27GOTEKX3R5drHHebo
 xmWnQn6bo25jl8FsGpVi+SKFuwO4f6k84CD5PBdi8aymKQxx7P+4Pucpe
 6l8vn5CnQquZDyErfHHdmnzqhWKQgKHhDYkE9kWc5LTpm7oEkOQgLpb8P
 7IkfBUIMi0R7wflP1PqCBWgWAYsLQr3jAeRzK2ZQaURdMS0w2TIHQVKRx
 yfgAwc+mTJeTNobcdoMNN57sjdtg4+xn1rOYleyG8IfbI3yglwcmTPSpk A==;
X-CSE-ConnectionGUID: kp74jh3NT1udsw6S+ZfcOg==
X-CSE-MsgGUID: wQdMe/LqTjurWc7vhERYYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5679188"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5679188"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:37 -0800
X-CSE-ConnectionGUID: cxrTd0RgS46rEvCKjgTADw==
X-CSE-MsgGUID: hjbE8ArDRJas/pjyOWmUTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15455015"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:36 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.28)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jonkFHrRYs9tG+RVV/vz2VJAuDf0eoCDHtJBrw8n+0CJmrPNx6jMxrWdzyLPAsxG3bhpRaEmA84HXawU8Mx9spSij9r2PMgIiL1Z9jIHXD5Wp8Nd3f1+pdQVQUflhfb0fToC74u8M+j0hDJrquYWszvT3oqLxWPGT7518yipU+vkGsgAZGSRywdMvhqp4prj3DgAJeUW/hg29CYn7Neye+0HqcewwVLom2p7UqZvZ8h83P40JwAZbH9CJhr3RQ9/XHFAqfRyP0DunzpOoVVNZoKXbNhzA9OpRk4vcxV+SS0jcQUZXXsUf/dlnK8PLoW1od+qL//CNissDCI1S4FARA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WiirNnI53jwUPUaFejseMw4B6ZxmAVPTnth0IRVPNTA=;
 b=QX/NrgcVkSzBrv5kqM03GTn/dy5a03ETZfUYz2mbpGM6qmEWIN9Q2H8+CH3FhVtumEznFjEN3E8JaGxfZdqRvFQbwG33pKQm48/vEpZIUY0uXKOOrZtWh8/bIdlAG3cVnPRoGFaBuzUY9I14xzzlFuVCrFUODEyK1L5KBfJaN/UmkX7ZVbSl3m6z3EHldZf10J07k4bgDZcD1OObLk7C8KacYj3t1v0BthNKeWYaNQHiEJwQv6ErRcPpS4U0cIwF5OQjNGjbKSYzfbikPOrw4bzSO4UrWD5hA6RfKFpskdU+k0HHd7xTUjmAfz5wzV/zGM6hjgyr9O5ej3gwwKTkNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:33 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:33 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 02/12] tools/gputop/xe_gputop: fix error handling,
 clean_up index and leaks
Date: Tue,  8 Dec 2026 14:08:26 +0100
Message-ID: <cc45041a9f8fc7623c4e378fb6be8822d0f787a5.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a2caac8-f3a7-48a0-9dd5-08df552c5cbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Xz43E0ZTkOIidIy/InXzoecVlpFdKxpSX+xfG5l//b0d8Lj6Rp3b9ktnkdR2ypYzMWIRQxuJeTu8Avf4rIphwH4ucVKRciRMPZdNZOYu3coEHFmfZBdCIsCNquaG4+bGpE9s5I89B2igF540Vq78Yw2Fb6R1++aZNR32y3NqySwF/62nN1lNsiiOYME9sOx2sb+mJMg7WGAnKcuaQiWuysuCE9BK1IYhe5VcejNfVHjR9fWGFsc6+H7O0ockjE6H0hchkKc+IxDAeRptU9skppyJQSo9gR2xJB/ZcLM3rxeHZUJQDSHOtnM44L8SPhETtUSkf1ee7OmvfYRsSL8ispyzt7Hzst1qy9ZU+k4oKI/e1qW8x0bGH9mFuOsR+8C0Iwj8XycZA11k6ytlDbSqr9XDP5igBY4p5AUYFc/G25GRYhZeIG8tj3fUvAuiTsE6INiXaq3Gp1t6j1uRyzWKuYroUlqfRLACh9f5zXmCSpOcJucMQEdLr+6Ypsgn1u+XlqD8dDHwwlt9syqqiHsBuYzgQ3rHunF/YpVjsMcw3mcpuqshwjf1sva8NK2uGOAqk2/+Jv1q51IAIiair3qWycWuRc0rW6PVhXi4TFiLniNuCtAlpBqgKUYXIHHYMJBVXaLw+/HusthsUTTfWY50Om+MOFuxRXvd/EVJ6pKQpuQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kOshiKoIcIvoVOJ4X0egcdG23Ke0vWnYBXwai7GNaeW+gmiaswmlcAQEUMtF?=
 =?us-ascii?Q?MKs1EafpbZeps2fN3AFSq7irexTKCVchWyJ791jukabYECHu74U/DboWHSxy?=
 =?us-ascii?Q?a5xkPqLRieTl7V0oy5fh/t26k0o+YwUWrgNMMzYNuT4PR0Osg5r52vHq84fj?=
 =?us-ascii?Q?Ymx2dO6M/DBB1tgBd4xk1ufr8F62D8u0e4EZTi5Oizy4rbaSxSIAVnYTanMK?=
 =?us-ascii?Q?CIb7r2Ax6AvhOrOffqRxasZm9M769k/UZUB8PaEX8yc3OgrrdLpvuRiNKBQL?=
 =?us-ascii?Q?rCVXkesVdsOU3vsliKlF3BZyJotzFqyPmzCqSf4bW4kWB57ipbLNEXbqyv4d?=
 =?us-ascii?Q?tPg3kWZt3Vo9nxMdqsiBD8dK1G5oyvsH2EieFtih565WZGs97WPq0pjVAjG6?=
 =?us-ascii?Q?LsiEL5R0Aya17mIydZeYhnpUEPgGM5Td0ojEO3l94geZ6vONkrMhz1NGY4Kv?=
 =?us-ascii?Q?0ARMRUY+x7VQvd/H9H0nW4Fo/kIYJxzCoiP0bHROXDnNQ5phgboqhZ4OMb1b?=
 =?us-ascii?Q?nia4o9mbs38EVWgtF1+DpnBos4V4gf51pAZsxms9BLJcVOQJ6F9Imb6nKOt7?=
 =?us-ascii?Q?RKk4MKBKgHs2GFEiYlHMt9NCX5826WyLxPJNDWb9W7thDL8qNxhvujiKFUhf?=
 =?us-ascii?Q?eibYhDAjwjLmyk3DvX37OxRtQ83P4remtDFd/btDH3nZKPrvB0EnGphvc3Ke?=
 =?us-ascii?Q?AkIGWACwY4AN9PQq00DA2+AT7HftTYkSW4yA1Bc3usMGKjtWvfEejumN0d+i?=
 =?us-ascii?Q?KcTr7tGx9dMRkdVAe9UG56nFv2FnWTXbHOm0+qK++XWLqRZkgRqlDpXjL2ly?=
 =?us-ascii?Q?HbmzXa1hX5a8UpN2lyTwoi3b25wKwevuU8r8RqCZkXL6cq7WMaXDaWYbtHGR?=
 =?us-ascii?Q?Ueyl6JDispl7xeHnvuCSkbK1EbZ+D+2nYVHTeRjCOCkZMNWrQL/hbIne8ehK?=
 =?us-ascii?Q?uS01KyWE4s3HUgdqjJqqYYMHtWzowBByLaRY2R2BwUBv7dZ5/qr5jPGhJSBu?=
 =?us-ascii?Q?jIgHxUJMO32ZuZ74+ktcAexNRQp0CRztE7VDvrZuu+inHMfsyTFALo2ZsGFB?=
 =?us-ascii?Q?kSiVd0nStBigdwn+8uWLmZ4Iv2YXFmUV7Z/7a8cFsyB/YzVpcRcrtWVM5Atr?=
 =?us-ascii?Q?wLJaG8hGncMsXf/3XYx1uUMQtCNV3ulfv6w3ipxgh3LcS/PRxToueoO+bnhI?=
 =?us-ascii?Q?1phpTAISNFh7+dBIYoQGsYaom1QvfDTur6oT+dZ6+6ipxIrs7mWioHRPiV8r?=
 =?us-ascii?Q?g6N6HuZFjrrjP4zOyScxaRsh0JxZdiR3xQM1hC7t/9OazqVfxL+l7uTBACLv?=
 =?us-ascii?Q?w0P3DEN+TUJc4flF3OWfYxyM8+RqMla8edlUErB6WoilHKa5aREixLlJPYvG?=
 =?us-ascii?Q?8Z/ojXjOYI6eq+sSg1dmvKfhYpzzAe5EkkJxXOqVunnAtMUS9lK2vrdBi7JU?=
 =?us-ascii?Q?SfKroqHFENrXjiPWkScyDrC6gqHavSHR3tHUelX24oRJj7ID/sYl9eu/UUDW?=
 =?us-ascii?Q?zg0tGXHvmqKovO5PV1egUDvq85b8nsDvAIeDptOnFDd0rkKJ4qI6VEB4qkNc?=
 =?us-ascii?Q?MI2cn493mxuFRTpu4AXRHMlnwy5PXOj2xDbMy+TvHH/FPjWbnxPjlEtiFbdL?=
 =?us-ascii?Q?Cv06rKZBAVxyS5nay4UOzO2t62qJcz+sMQ6jD8IIx34lqJlcHwSi6tSkVPrU?=
 =?us-ascii?Q?zbEL/12EibOrv7nA2c/+BupXV9K1dooBejwIyv5iSXvPeVC1CKxKCr4US8h/?=
 =?us-ascii?Q?kv0yxIB8rjErzamB0MqWdoP5dRCS2+4=3D?=
X-Exchange-RoutingPolicyChecked: Gl5qCP0NKC78znbYO+LS4+ixNIbd9D28SZrDVh1NpdoIVtwxcNPdXvIBS2xTzJeBmAhDTqPQKKet/rIkIHlOqW+9pH9CJ9y4AyJTjh/nsKM/w5lXGXweMWIx6VFaA52V3mFkTofWONdsTiMyKGFQk7giMslUZWrDU3ZsOhsSXqdoEds8TumqZS2lHdRDIAfJuJec2HrZ15yzTXKW9Uv2MB7IQcA6qMUfOMmSQtPywXOxVjgLYgvxuGPOQUU7V/M8bgwFFa0yiPBIBb5ZBOImXyhtoQb9s5zPtEL+D4PlIUsS9lgbklMC/d6H31KiyHPGwwaI8TBrFw5c4c/jCywe8A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a2caac8-f3a7-48a0-9dd5-08df552c5cbf
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:33.4168 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fxj0VtrEJ1PxCaEEPcxFfC/DIk+v09gskXvNSXwqd4p8oChe5Vb0Ekf567OoexoUx2oU8w9lnJ1KdlgYAGRz4qkFvwFWwx/v14TLX24gXYM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4688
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_populate_engines() used the leftover asprintf() length in 'ret' to
detect failure, but that value is also positive on success, so real
errors (bad PMU config, asprintf failure) were silently ignored. Keep
'ret' as an errno-style error code instead: reset it to zero after each
successful step, and treat any non-zero value as failure. Also fail
with ENODEV when no engines were found.

As these errors are now reported, release what was allocated and close
the card fd on every return path instead of leaking it.

xe_pmu_init() did not check the result of igt_perf_type_id() either. It
returns 0 when the PMU device does not exist or its type cannot be read,
and 0 is PERF_TYPE_HARDWARE, so the engine events were opened with a type
that has nothing to do with the xe PMU. Fail the init instead.

xe_clean_up() freed gputop_dev->pmu_device_obj (always device 0)
instead of gputop_dev[i].pmu_device_obj, corrupting or leaking memory
when more than one xe device is present.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop/xe_gputop.c | 66 +++++++++++++++++++++++++++++++---------
 1 file changed, 51 insertions(+), 15 deletions(-)

diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
index 0fdb7fe3f..543e7b9f0 100644
--- a/tools/gputop/xe_gputop.c
+++ b/tools/gputop/xe_gputop.c
@@ -65,7 +65,7 @@ void xe_clean_up(void *obj, int len)
 			}
 			if (gputop_dev[i].pmu_device_obj->device)
 				free(gputop_dev[i].pmu_device_obj->device);
-			free(gputop_dev->pmu_device_obj);
+			free(gputop_dev[i].pmu_device_obj);
 		}
 	}
 }
@@ -128,13 +128,16 @@ void *xe_populate_engines(const void *obj, int index)
 	uint64_t engine_active_config, engine_total_config;
 	uint64_t engine_class, engine_instance, gt_shift;
 	struct drm_xe_engine_class_instance *hwe;
-	struct xe_pmu_device *engines;
+	struct xe_pmu_device *engines = NULL;
 	char device[30];
+	unsigned int i;
 	int ret = 0;
 	int card_fd;
 
-	if (!card || !strlen(card->card) || !strlen(card->render))
+	if (!card || !strlen(card->card) || !strlen(card->render)) {
+		errno = ENODEV;
 		return NULL;
+	}
 
 	if (strlen(card->card)) {
 		card_fd = igt_open_card(card);
@@ -144,11 +147,16 @@ void *xe_populate_engines(const void *obj, int index)
 		fprintf(stderr, "Failed to detect device!\n");
 		return NULL;
 	}
+	if (card_fd < 0)
+		return NULL;
+
 	xe_device_get(card_fd);
 	engines = malloc(sizeof(struct xe_pmu_device) +
 			 xe_number_engines(card_fd) * sizeof(struct xe_engine));
-	if (!engines)
-		return NULL;
+	if (!engines) {
+		ret = ENOMEM;
+		goto out;
+	}
 
 	memset(engines, 0, sizeof(struct xe_pmu_device) +
 	       xe_number_engines(card_fd) * sizeof(struct xe_engine));
@@ -159,13 +167,22 @@ void *xe_populate_engines(const void *obj, int index)
 	engine_instance = pmu_format_shift(card_fd, "engine_instance");
 	xe_perf_device(card_fd, device, sizeof(device));
 	engines->device = strdup(device);
+	if (!engines->device) {
+		ret = ENOMEM;
+		goto out;
+	}
+
 	ret = perf_event_config(device, "engine-active-ticks", &engine_active_config);
-	if (ret < 0)
-		return NULL;
+	if (ret < 0) {
+		ret = -ret;
+		goto out;
+	}
 
 	ret = perf_event_config(device, "engine-total-ticks", &engine_total_config);
-	if (ret < 0)
-		return NULL;
+	if (ret < 0) {
+		ret = -ret;
+		goto out;
+	}
 
 	xe_for_each_engine(card_fd, hwe) {
 		uint64_t  param_config;
@@ -189,23 +206,39 @@ void *xe_populate_engines(const void *obj, int index)
 			       class_display_name(engine->drm_xe_engine.engine_class),
 			       engine->drm_xe_engine.engine_instance);
 
-		if (ret <= 0) {
+		if (ret < 0) {
 			ret = errno;
 			break;
 		}
+		ret = 0;
 
 		engines->num_engines++;
 	}
 
+	if (!ret && !engines->num_engines)
+		ret = ENODEV;
+
 	if (!ret) {
-		errno = ret;
-		return NULL;
+		qsort(engine_ptr(engines, 0), engines->num_engines,
+		      sizeof(struct xe_engine), engine_cmp);
+
+		ptr->pmu_device_obj = engines;
 	}
 
-	qsort(engine_ptr(engines, 0), engines->num_engines,
-	      sizeof(struct xe_engine), engine_cmp);
+out:
+	xe_device_put(card_fd);
+	close(card_fd);
 
-	ptr->pmu_device_obj = engines;
+	if (ret) {
+		if (engines) {
+			for (i = 0; i < engines->num_engines; i++)
+				free(engine_ptr(engines, i)->display_name);
+			free(engines->device);
+			free(engines);
+		}
+		errno = ret;
+		return NULL;
+	}
 
 	return engines;
 }
@@ -255,6 +288,9 @@ int xe_pmu_init(const void *obj, int index)
 	int fd;
 
 	type = igt_perf_type_id(engines->device);
+	if (!type)
+		return -1;
+
 	engines->fd = -1;
 	engines->num_counters = 0;
 
-- 
2.56.1

