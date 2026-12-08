Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DECC606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oJdhAiQ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 152E410E711;
	Tue,  8 Dec 2026 13:17:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F99510E118
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735321; x=1828271321;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=c++j3kz5MWpd70wZlV73M5idmKxuyUy3RxSAoCY/t/c=;
 b=oJdhAiQ9VH2swhj/Ob605Js/Gtjv3rvTwlnyBlqPr5LFeyXnCqlDFCqk
 vDk/TMn1jQkZCQPHkSgMLPMuI0x4gF6jcJ2GQ2uzd8wBRtYJOrY9gOZZQ
 kQTOXGgkJXRHZObr3XKLwk2EevmnGTmEIvdmeEksdslKj4iZadjwCBwTR
 Crb7Sf6cNNT2kErlvJ7tIYmql+ddNlcnR/oXR3zHy6NRHN1vrjmIXAWiD
 OzvHtdSrpbm6jmkZo7CmGqwQLqSC91SGY3NAfOToyJfWvicSOgo0SwBS+
 H26AfqI/CRVgrhaaHMvJ0MehxTg8VicqDKs1JAh/AYjcx9SuCajdoFT+Q g==;
X-CSE-ConnectionGUID: +Agya7elQUWH9R3Scd8/sA==
X-CSE-MsgGUID: kK7zlnaDSN+Q3yKTxiYQ2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5679199"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5679199"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:41 -0800
X-CSE-ConnectionGUID: keKE+tQ9TWy/C54/izT6JQ==
X-CSE-MsgGUID: SWgmfJDlTC2hZxGaXG7MUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15455031"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:41 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:35 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.28)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yrtu1QoX5w7kk2x336e7evk6EwTyIRIVUmvaODl97FL12APrwGPWe08DUesqcIl3nZ3mbcrWT0f9OYklWHjmiqXsD6lrOVClBGgIojP4xKgI2WumEHI24l9F+39UUMKfKJYtDvLFHTQr5s6pQHGs+CRXsobddPaubD0pN2USasqSUeUPY4KTPlrGFLhfLwYtkC0n7G5WHN4GtLNxTgoZ0xKYvlOwFRszUR63AlJHSWFjlpXzn9ZlzAiCQJkyBcGeCgyJ5dayWDZrZIW2hz3fNk3D5Dg2TD0tziZG5NGNnu4//IC704ZxLUOxkZcQt1DCS6kT9ud1mGzM/XGi2dmAAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c++j3kz5MWpd70wZlV73M5idmKxuyUy3RxSAoCY/t/c=;
 b=iaOu4OAGvSaUDo9XDY/eNQYw2zfomHctm2aSk9OtBZnYj/DAXqRmIiavNhCC93j/w/zqLAHnUfKASf4sHLhoLgqII6je1QnI75p6kv/3C5cfmU3tQ4CMa36X14DIEcV0Nh5t4092P6jV/8sKkFq+uxi9Yr9cl+asWmAIYzWUAMp4SNXdmor497v4wQdHqAcmRIu9NkNQT7tUokwqJiMkNyrM+M0emM6bgrJl3rShNCzD14CcEP3xMIn/458b6gaD8Mb5pZ0U8i3OcynVwZTHWT0dzKSAegHGbPrd0mk5kLNYeSh82NbiaR1wTLrWBzBbZmNUXr6oGY4mn3BOginzaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:32 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:31 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 01/12] tools/gputop/xe_gputop: fix struct layout
Date: Tue,  8 Dec 2026 14:08:25 +0100
Message-ID: <c41407b1af3c1f1aad8f2e67059f00344c59bb00.1796734916.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6c038006-954d-4c41-fcd1-08df552c5b85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Vvroxy7dMa94hP5OKlYnq7e6q4DD8nFn0/kUunhCkvRM4g+H+KojgxTNsDXB8SCzicVssIRpPb/ubJm6D4luxQtKJtqYDJ4BNYCwkpLTGx2hBemSxIV910V18GO3F7E9BExHpkbA+svGeeOrAmdiptm3JahfV/uy5SVTksdh7kMRKzmEXjbzJu6ZKwgVRTp1AyRQG2mLOq+F/hJpTZlpm0WuHaDXiftaNR6vF2mK5H4VgY+8n5cwl0fQtnyhRqVpchMzW/o56oX4xQiMnFnw/ezLXdg1dyOCUXbd+CUS8HfiBVUIUUeFSU+CAAJyD3skO8/+fGTBTD9G9tggIgPh3aXcNSmJZ+YWEo5x0v6FAIOu2JMdApoB3pm/I5Xs+MhXcyScAyg/I6XMlNA+/3rFgXSbs9e/TzhP7QXrn1N+gqRbGfBTZ/nHvCHlXhAyB75s+TGBZzvzVyZx4BT9JyDPnpCLWdQR6ykBfgXnuvaGEPIa9J96pA6ViFIU+rPHvrObwOZg5pIvjvFDS6VML81C37V8jZrAzAKXgF0G54nIEbFT1cSRGZ9LgP6hqW1KKKCNwM3v4cTGCfcw/q6NuRCf34/wQjbnyHDW/mtbv8CYW/wAK1YjNptqwi+ZnQs6jwu9WW43DHE9D7PPcLwMoPXxk/KfmHXDwd71h/67I1My0us=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KxdzIXyC1TIjA8P5BmugTzk+LBI4pHTZAJIem59nJ0IUhmPCfswSAb6v0c9H?=
 =?us-ascii?Q?HY/y/10ciHFp13XkP9bGL0xBc7Dxpw+rG2FLaO19kw0Zyn3H7sE5Ni8Jb8dK?=
 =?us-ascii?Q?41Gn2pwhJgMjlq34bJ9HnGRqJ3QM/7u9XPtNLaEBjfYvMltHUIV5U309TW8L?=
 =?us-ascii?Q?NrKV+Pie5u86MwvbWHDlWsrUpGFVLmQHXseENs7kKKxdIX32eQpMM/4qsp5d?=
 =?us-ascii?Q?P4446+LjnkA3tEmEOVxn3JQJbEx8MRp02/zMRgfrZ/Qbdsu0Cl/Ip46XYcAn?=
 =?us-ascii?Q?pRwmwBQLX4PHE+UZDGcYXVW0nP9zBBG3WGnH43Qy9SbUgAIsVDK6ItL6vuNJ?=
 =?us-ascii?Q?rjZ6tGSlTed5ZGfH6M1aqXK2hjiYUd7F73ogVdpdFbotg2TEJTncWx+cczM1?=
 =?us-ascii?Q?Rmq/bdSuEpwln6+gBTxsJcYyMWOzv2zTOSiLtqiitEz66lL+/cJPWpQ65l8G?=
 =?us-ascii?Q?WuXXM+3uGLDHkg4nXuAxLWwUMxjC4mFMVaJYKWP99MOmOVZEQqbH1WVivPHP?=
 =?us-ascii?Q?Np5cI5F9/4VGlUyrFh8WSdavkm1GjTrOrx4Yjv4gb+JdGeNRhfO6nKSnP0KG?=
 =?us-ascii?Q?+mY6IW2AuEE90ZvWwZZ76b1yWlQr1NkaM1MkSrD0BD6nbzKcHX9lNL1ADKic?=
 =?us-ascii?Q?1eEINnu4AzjO2YFqrsKtQRXnNFDtuLwnU/PwX5wREW17QERxyVEfH/C2vvsc?=
 =?us-ascii?Q?mlL5MZs5Cnt8mQs7kuW4hj0Zuo5nZf+3oAHPr5s2wMnZvGjEE4ezfKonlDSq?=
 =?us-ascii?Q?xELkefN74U3kHH3CTAUTjb4g8Qav95hB8tcAxPTLBCURvaqjSu4Wm80N+PVa?=
 =?us-ascii?Q?uweUw/axEf1xONUJbGyTGdevESzBwA6+2UmAUvN7uAbjTnSSyIfHJxgvZner?=
 =?us-ascii?Q?TaWqu1hKQJHq8H6aYx8fk2yhyK7ZShzRfbeC9/4vZDBXjAFZtOZgxrsEsr2J?=
 =?us-ascii?Q?ryO9ZVzkCyl70UOi7MxPWot3epfk2g5V4ZL8Dsk6BsCbDwSQDfD/FKnWJWsU?=
 =?us-ascii?Q?pYqwhVGy338qz0Ldil/a4dXiBa2CKWvC5llMjfMZj7BB/xjldeIx6K+30rTp?=
 =?us-ascii?Q?aOAl27pnRKAhz8JlgKLV8i0mkha81IgGJz8CAWUaX+zSb7tOYPnlpDvCSAE/?=
 =?us-ascii?Q?onXR91iVIgK4WMSusWW26yXIluYIEBoxx/UhNM8+F1t7/AWJ3PL1PE/P9iBF?=
 =?us-ascii?Q?QOtnO6C9IDOfLo0alnY6QW1CVlHMDDXM1ajMRDaz3lTgndfLQvtXDkCnAMp8?=
 =?us-ascii?Q?lftwWRueRXTDjgHPQ5J7zbJHeVmoODJH9Zc+2OQpnJJwOWod7qDR/4Zziq1U?=
 =?us-ascii?Q?LT7Kwu8smH7k12JC1QLC99sTXCafnU8Xg3CpjeVh2aX9ty2PrmrPvqdD1b4y?=
 =?us-ascii?Q?iivRb6hhEbaosYU+BOIqnkG8tF6Cyph7ajEEKyIGqUU/Cwn6hvIwyzsWimM5?=
 =?us-ascii?Q?I2sYYVKau8AM//u8BaiJBhNYpwN7qBSuzy2BjvOasamIZC46AN1xZp4law3g?=
 =?us-ascii?Q?F0MFh3+xhUTVX7sx4n0LSqiOfUTXuzriUmF5r2mYA4pNKYqOJ0OSV5nsi7Go?=
 =?us-ascii?Q?kRI2aq3i23jg0XMSwX0zS08BQxHkLgkT2jCF9tMavD83jV6fEkDXmaXL/2Hf?=
 =?us-ascii?Q?Svq47RQP88v7jpJyGTTuh3jYUTadKdO6IySMdm8bgDUSKuLxn96OtiLuvg11?=
 =?us-ascii?Q?BzvRxMlE3DhS+ib8Wh3IHveODehz6apM/iObs+vSKYS20OSN6coV/mdS8Yx7?=
 =?us-ascii?Q?Oy8f3RNrASEphAl4P5ibjoO2Tx04VC8=3D?=
X-Exchange-RoutingPolicyChecked: NF57V/9kgLVdazzIL2jdXzDdvYKuMY8v6W3miHg2LfFUcyRy/0Q1u3Q7EB3hRgp6yeoYbe7vP8NkjPiKNWueS6nrxkTR1eLSefgFU6zLaGiT62yH3B3G+GiSzdCsrh3pdY05HjGcz4FoUS30PMt3A52cIxNfHJl3EcVa2rL/RIXmepJJGZvyIwZG7MP/Al8sZiNCQxxIxybqSnlMZ2M3CEwJ0+Wd4IIbzzR1L44fyFx0RE0Q+weSQwLlThYwcQTM3Vd40vjx+RQyUEsMzyRmyj5rHwUJWrfaytBg1i5CxDT6Z0pCc8wGbco1h9gP+Kfuc/B8tC6+Z8rNNELx89qqVw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c038006-954d-4c41-fcd1-08df552c5b85
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:31.4865 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zHyhp885zXHxdbkzDfxt2KGthdMybaU8ONZg2nEjGgqtwz2MJjy08TGPdXK/lhhELixECk2nMunGw7fwtr0mUpjoEczCh0C4gVGn2LRHphE=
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

struct xe_pmu_device ended with a plain 'struct xe_engine engine' member,
but xe_populate_engines() allocates room for multiple engines beyond that
member, which is undefined behaviour. Replace it with a C99 flexible array
member (engine[]) and make engine_ptr() index it accordingly.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop/xe_gputop.c | 2 +-
 tools/gputop/xe_gputop.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
index bb2caa6ea..0fdb7fe3f 100644
--- a/tools/gputop/xe_gputop.c
+++ b/tools/gputop/xe_gputop.c
@@ -5,7 +5,7 @@
 
 #include "xe_gputop.h"
 
-#define engine_ptr(pmu_device, n) (&(pmu_device)->engine + (n))
+#define engine_ptr(pmu_device, n) (&(pmu_device)->engine[(n)])
 
 static void __update_sample(struct xe_pmu_counter *counter, uint64_t val)
 {
diff --git a/tools/gputop/xe_gputop.h b/tools/gputop/xe_gputop.h
index 1e3856071..c26db0e7e 100644
--- a/tools/gputop/xe_gputop.h
+++ b/tools/gputop/xe_gputop.h
@@ -41,7 +41,7 @@ struct xe_pmu_device {
 	unsigned int num_counters;
 	int fd;
 	char *device;
-	struct xe_engine engine;
+	struct xe_engine engine[];
 };
 
 struct xe_gputop {
-- 
2.56.1

