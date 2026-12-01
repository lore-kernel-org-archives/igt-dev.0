Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4795F606A320
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IHcPDe4e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEC4910E1EC;
	Tue,  1 Dec 2026 01:19:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94D5B10E1EC
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087650; x=1827623650;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=RQ5deJ12WOvpHPYXrcL6odeBE5uuBCPZBv6fmG0DMkw=;
 b=IHcPDe4eICczWSTJveFbEKIXwectHfV2KZmeD1l5GMbK6OCAZqCQ+HKr
 jTH/aiBVsXRLwKcVeUhFCzPrTsZ4drMUUNYVKY0y8e0XaXcOMPDeKojXI
 aoMmtqwjy20qWBMRqNzX9gofXTGtN5rZxNsWpO30+NZAQTU9i1UU/RPhE
 8y5Z2Twinvskh1RI1/Rcp69JptGv9BvBh17Q38RAM1xXUrh5mFuy9ob6j
 tRH/W8u4gjK8ktBdLtReyEUZpBCEarSLFUGjvi+PoIL3O06DQV7Knz2ja
 DlHr66J7jH6xOo6jZW7G2S/4tg3IR2GziHZALEW9wh8oXZLgDe4zFsFE1 Q==;
X-CSE-ConnectionGUID: mM7tsQn3TfKMmwl3wkO3GQ==
X-CSE-MsgGUID: lhALTpgLTVqPbDdWb6j5kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5039960"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5039960"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:10 -0800
X-CSE-ConnectionGUID: HAX5g3UFRfyDsY7ZGmkJlw==
X-CSE-MsgGUID: xbTrCBu/S3esAhbJ/Dk0Kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13321607"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:09 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:08 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:08 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.14) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HR0lJC1+LTigWi9pSyq+ouTF3cyEM8fbChXMMiAy7hM6dAj6NlNxswi8syBwLdGvkCSBgsDC5y5d/cw1oCL/mY1HMIPhO7gCbu5hR6T0oxR1MQH9MGAsNgst0/a5uXI8Nmo+wGEaaJbqbBWjNONPo+gq07Xdn7xXnO3di6Z/9fvbHaT1eju3msSD8XcWNfZcBCgxhjm6SyDAlCdhcBvxkT1Ig1IKvMkpw+qQCsQ+4CZEppf83W3KK9NV8pL5HBTEEcLFHVQ9qFeeQ3mtu782SXY91nbTAMFFkCjXsle2uG4JHq+jauiTzjKmVfniIUIlJVR+6sX0fio6tkHIHGu/bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RQ5deJ12WOvpHPYXrcL6odeBE5uuBCPZBv6fmG0DMkw=;
 b=DtIqel3M5QBX8DaCJq3pYXwPifzjX+3qn3nAWQkO2viOMZBEYAnFo5NSRH7g4y7o4Uc1Iomby+8sMC316836t1/QTIjKotetyFwY98dFiuymiUr2AUsmF1o0WOWidxtExMMuCyTeDwIzrmhHxsk4B0H2e3T7rQKLxNdkHRRG9QGxYL3MOBt9esxyg+T7DcJLSIlHpHYidfsTz7sxib3QfUO7InRaI5O1/+RgHqICGANIPvU/nYqw6Ey5CxWSqeuwVU0AtpcWlQw5LQ4eNBLf/gM4uCd7IDJiqgr2s9fPFM72XTrqH98Ad8amJPeGyIs7vWkhlMEsKt4L/qb6dj1UCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:06 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:06 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 02/11] lib/igt_tools_stub: Add igt_gettime() and
 igt_nsec_elapsed()
Date: Mon, 30 Nov 2026 20:13:57 -0500
Message-ID: <2087f327b8acf8c77a9f3747565382c641d63262.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0298.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 171ade75-5f0b-451c-e0b4-08df4f486541
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261021135927099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: TaNKzJljGfJNHxL1V8UPj5FefKV9nkRBZNmGQge1C7mQH03TfVQz451c+3kplJzQ3ST7C9lFB3LEA4LEduXuU6L9Jt2OW9n/KfM7K7VLy0cUOoAQSjxr2f5MXYBXW2KrkrdKX3bqmzWyw3hLS2i2qtHXqZBPLD8AtWqgcLBO4jCvu1hg6EqW1whVamEB7GlNND7ihTzAFrWbz0KlteB//HxXC7pjWiWUSBQlDCv56r9CEqEA59Pzsf5h3+0T3vzaF5KwNIomGcOI80RG2uqI2Xspl9PIOqydDWrAU5YVAd8feGRAM/YPoaD4UW7ZzDGoGr8bT925H9r5wQucsr8Ot2kpQXXBBePb+mR8PvmY+JvpuPfJcR/irpQkOz6PfbPEYBrWv9rbC9fWs6wdhvdmnrknWl+OPZAyRE4OuOYnsUBwYthYzb0XMelPvrv6x78/muaWj3h8y2KU6WJLQkzbCpxHvoHd5vKRTxLRXbk6ZOzDibxwLhI9uKTOwrFTLhRkaMIL4H7BSN3PGPEqWtJKyefXpKioTxTBcCy9nizPFfDQbwQYHLtZoOv3Ed6WmhmN2Ka9hdP895yjG/nkh25/Ao9LSyZy4W14FxfP4hzSH0de9CsvhWg0OOccIm5Jq9eChQGDjUVKVSi1t1rgh36zM6v0+9alBkb73Ti2TC5EH4g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261021135927099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mGpjywKzlow/KBbEWHehkqtaj+SuWhMXTVR/wchKlEDzxhmZ9p6ot14kPaNA?=
 =?us-ascii?Q?NesHGb0aFDKryVih3ZqoeHIk06TbvddZ7UvJitN1YAVcUFqeoarYvYsuez/5?=
 =?us-ascii?Q?3rUKLIc04BLSm6KqDQFm+IXNkN082YvgFJ/fqIR3Do9vHoHd2fC1PslQiHMS?=
 =?us-ascii?Q?WmHPexuVX9d1w0Bi0V+Nm98BY8eWdLv85zugrsv6+plyAwZT5z/gdHYrnA3c?=
 =?us-ascii?Q?g4uPTdCgYs/231p9BPOsRD8rywRLFsWOCEYqTdyzLMfZKo0UZxP/oAR3Ab/c?=
 =?us-ascii?Q?AcfKMSMQsdrIw119mWh4BWNIweKJWw3xiRdq9WAQh5t5vYBGK1mMjODeFflh?=
 =?us-ascii?Q?1VEEZ/HfYPNZgpDSZ7nYhfHyTSqcC1c8z3n3CQxh10Fz6UtoBW9HphoRDfI4?=
 =?us-ascii?Q?rSDo7gy4BiryIM8kqRD/dyiz1d+KW/JojRMT/frAuE3jNGMY8v8vSSC72Pzj?=
 =?us-ascii?Q?byVeg3lkUZmcmqMykLfA9wRMnlaN0QFm5nAw6lmVKg7/HBGOJ+i7UAyBsdli?=
 =?us-ascii?Q?DwdrDGKcFkmXVzZstjEpIeBN0lhqhoOlsKG/joGT0L6+jIuYfaN5G9XKeczN?=
 =?us-ascii?Q?P2jLPpcP+6WNxl9oMv2PrDAy5TJRa1ZF/+1AQWdtw/Vpey6+B0mXsWG9XIPV?=
 =?us-ascii?Q?wqLtim84oeMP3f86KHhN1culRG2B6w+5YQhWZ7wXHHk6zZ17LqJuFD4ndzL/?=
 =?us-ascii?Q?5YCwtK9Mfk0h/Hq2p2eqeU7qx8ehyUs5dF6A/XyRoE3q/yMxHoPG5Vck4Vgv?=
 =?us-ascii?Q?R0Y9y8yzHcRHbx34AwZM/2vv8AQxhLyIg/owu0J1kfag4usaelU2azCWx+Qt?=
 =?us-ascii?Q?froKqDjkcV8WXPXYmtf981qWkDVlLF8T307SToeypdJf//TP93E6zmsPmACk?=
 =?us-ascii?Q?Jn6xt/7IDurGbUnYFZDUaCYM98b0O/HKzEJKdEXLHtUBgTVmSL47FYZ7mHd1?=
 =?us-ascii?Q?2cUBqYvLV7pvfwD01PeEuBaD3TARIR0kgMMPNc9o8S2QCK22B92TiaxdaFSg?=
 =?us-ascii?Q?t3dipD7Ifen44eRdWgkNJN/y092tqbtl/OZGQPaGFm6ws4rlgSgDmWESIyEp?=
 =?us-ascii?Q?3Cb1yvdwfzq/a5FEEViRHQp51DuNYA89KD8h2lMtp06q6Bh8IWeZHoX0ZL1v?=
 =?us-ascii?Q?YdQnc3p1/xTiPhYfa5WGB5lloN/UueugzobBo86hQcRCs7kWwsexwBDgxxm2?=
 =?us-ascii?Q?gMEGbQQGqsJ2qsvQHbsx5a10u3xOMg8JsDs1H7H/R1QKJYreET+ngINZXrPh?=
 =?us-ascii?Q?r2cWbwvDPTQoKs4PxxVwmm/TPlL/ma5aDW7QMgfBfUrW5ck1nfwd0FU1SEUx?=
 =?us-ascii?Q?4M8QUiBxBqCPqRSXWexFSwTue/WRSdFtda+BfKD7M7vpAdcaQqSwLKNRvy1P?=
 =?us-ascii?Q?TqjxoE5zrXkyZ0VmDADfb4NYDEb+Pp1DP2hL18ZvOteInYVYlSkYjbc+txAS?=
 =?us-ascii?Q?edfE2hzBTtDFx90G/iucCGyh6ZvPb4hW62DVmFinVG/sNDkrSPWUJeX9+zKa?=
 =?us-ascii?Q?KhNbebT1vx0pjWm0Io0NhjBanXIvQXUKZlt55yWIEJXtyRbPvJTehdTgC+sg?=
 =?us-ascii?Q?k2d/DSmnsprSP/i3EJ//ZGsfwoFl+422UYi47vIFo5ErqFkmvsMegxZ0TEKS?=
 =?us-ascii?Q?YQultIEgrPa+shbKpkQ6YnGsFtUW90R00Y0tLEjClK+NI+dE13px/mbtQUD2?=
 =?us-ascii?Q?VsLMihMxsVTtzLsjukvVYNwElInM+V1JJjrVlTGVP1SSG6MS+IAFjlRvr8rd?=
 =?us-ascii?Q?sQ7WM2D8zA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Mrd2t3H/mul791Lvf/HJihuIO32uHNAO70sfEHO2wfeIT6dfEKrFgIErF/EKsdyuM3VOkuCvl6VJ81mce/RuEROoyT9Po2TAFGmZJZaqKFbSBQuVs2yDgVSFOlBq4dcBgxlOUrIMRvbKkc4YjE2W8Lwts++hZOX2xm/I2eEdRIbHJkYvDS4vPWUQoBCGFxBk3Y41zGOBMCsw3bNKY3B/ppoaNdk3iIwPRV40hj1AlBWOkDQM27MDl/8KFvUV+Z+IVIVa7TuQw2N6w2YlxIBKdbdrGVJFAf6Yuh9qAaQofSKxId2FdSvFJvTVNehcfwFC/602SWvSyr9GsLCWUmOnyg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 171ade75-5f0b-451c-e0b4-08df4f486541
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:06.6834 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MiKtruXVyGJGxB8Adq6QfnrQAPNoikQFPQ1E/LVoHzUoOy0vVEBfGOZLfdB2dRTtFfpjdFCaHv9gsDrT0hWUlw==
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

Add tool stubs for the monotonic time helpers, so tools linking library
code that uses them do not need to link the whole igt library.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 lib/igt_tools_stub.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/lib/igt_tools_stub.c b/lib/igt_tools_stub.c
index 21dc53f3f..ca1e07407 100644
--- a/lib/igt_tools_stub.c
+++ b/lib/igt_tools_stub.c
@@ -28,6 +28,7 @@
 #include <stdlib.h>
 #include <sys/stat.h>
 #include <sys/sysmacros.h>
+#include <time.h>
 #include <unistd.h>
 
 #include "igt_core.h"
@@ -118,3 +119,24 @@ int igt_open_forcewake_handle_for_pcidev(const struct pci_device *pci_dev)
 {
 	return -1;
 }
+
+/* Stub for igt_gettime: read the monotonic clock. */
+int igt_gettime(struct timespec *ts)
+{
+	return clock_gettime(CLOCK_MONOTONIC, ts);
+}
+
+/* Stub for igt_nsec_elapsed: nanoseconds since @start, which is set if unset. */
+uint64_t igt_nsec_elapsed(struct timespec *start)
+{
+	struct timespec now;
+
+	igt_gettime(&now);
+	if ((start->tv_sec | start->tv_nsec) == 0) {
+		*start = now;
+		return 0;
+	}
+
+	return (now.tv_nsec - start->tv_nsec) +
+	       (uint64_t)NSEC_PER_SEC * (now.tv_sec - start->tv_sec);
+}
-- 
2.56.0

