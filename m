Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A2C606A699
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ccMRbxgT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE31710E0E2;
	Tue,  1 Dec 2026 01:16:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8BB710E0E2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087648; x=1827623648;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=79P1nZ1kIotqeKfAHy64jZZTp1ha5VcbzLigbg35+EA=;
 b=ccMRbxgT9R6xQnqkMzYX0+eTlhUa6Dy/CDDE/Goukq2u6BRx6+EPtHiC
 2E+ea9yLj6SzT8MONcAA+2vUs4uyqUfDcc5qsqopyU3QpYcByPf0cUP2G
 FNMgbgNSFAgCCbq6LqMlP8xpqiuNdyEa++WiUTvkBB/1HdX0Cvr0kpuAz
 SqnZ0psaQeHlL8pQcnc2JMULK12m+j3VjhJxL9p541X5FNAoBryRTthNN
 tVwO51GusWKvPLMS4rsj/1AfbxdVIg2QHtptgxRboc08GnfjzPzSxojF9
 2REeeSdbRZ//Xo8l3XXJOmG/QyjTTCiDMx68r3nJ+Z+BnxCgH+BBCqKp2 w==;
X-CSE-ConnectionGUID: lO7pkuWsS8WTvduVWtVOmA==
X-CSE-MsgGUID: acWIVcPISECXy+Crr5jYKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4988612"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4988612"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:07 -0800
X-CSE-ConnectionGUID: +vRz0iEXQa6iINXjiY0qvg==
X-CSE-MsgGUID: fC0F5IsURoSZFw/ea8jOPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13323089"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:07 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:06 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.13)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u3akSPzZrVms/lOJpJoebaZEAOpZvAFc8xjzcdXjaTzlAv6nCTQ6l1m+3t3h6Tpyzfdio7ajdscMXZUUUrx3CGA+C+pKBg2ySk5Sfv2NeF9iX2iXnENCflxWhx423B3+qm7gJIN13Sboc3rF9npFfHYSR8vjGlcwmb9olFOnjpKUnx+afIzwUzPPMqK68hJGXOG22Hd2WQTI0j5thI7cA1hWGEh8I9m6SxfsKL0YiScmPf8FrXBaySsohED8gaTr2bA9FQtWaFREIEOPR8DoNs+87WX9LqcN/HefHaFkmW9sWFo6TDIYe8Y7PfyWV/VbPvFeYWsh47c6NrPSAYOtCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=79P1nZ1kIotqeKfAHy64jZZTp1ha5VcbzLigbg35+EA=;
 b=eMwmmK2IY1LLXTCwsliGo4yFCJ5pqRA4icyftNiC5AT28f2VC8zJk2DAGMV0C2Cu6yEMbcIkY7/PRonlA1kBNvNP/PJDA+Nid6kcxnvgNi7xccsPdxwKTS0fA0CSgywT1AFVTzHr3AQcTIEIirnpLUaOK3FASO1y1rse+zoDCe0YYpSIaPrP9IEsBUR/Dg0hfsBsrMBvMEdrHuE9K708XIcuOSrq4JeZd4JvPc/oXOLnjwrdPnH9SZz4mxtfAKHe/kOTAJdpAd/yP68Akn3Nss24MtDZ+BwRiM/EaAcHTUnnQth1ky9gTfWtGUaOrZD0mnBNikKq3L0SMeSR7jQApA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:04 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:04 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 01/11] lib/igt_drm_ras_nl: Add node and error counter
 listing
Date: Mon, 30 Nov 2026 20:13:56 -0500
Message-ID: <6c5d7dce8d424457143f3a68f655d7c2f74131cf.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0110.namprd05.prod.outlook.com
 (2603:10b6:a03:334::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: a8753681-4ddc-43e4-67c4-08df4f4863bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: kFYcCAc/yS3mKNQ9u7PpmPA4NqH1KzFTXQqn+cjkFcXcHNYwIxGMmj6vHxLsPy3Z9FyW9slNJlc1hCIJKNvSabTl7ugp0P8KFFDD4A6s0yro1JXt0SItr/U/W+Sgx1UbQkvyXWWcYIlt9953hGCoTOeixvj75qdNHP8j7gq5KQTp3616weY8NbCX8S9niOfsezJyDtu+RjkhcwOLyEnl3Zk6mM6pcKYbebHS70SninryY07+cN5wG+eJq1c+YAW/v11n8RUSjWx9thibOqlG652+DFGy+qJjyar3FXS9h/Xh13/XmLvSe7d67L/A0XvoH4BQrIj4FLDi+Zzt4S9K5XE9T1IzhsqmZq9sAXmNMwJ67nxdqJ9zLYQtPfmkmDakRIjWWh7zqBzk3NWCrtn+cyt3rFoxuSzsTeGnIb9C4UuyABK9BJHenv3CKH8M7SESmfjKVRUtjOyNvHyGFbI0r8kYhUQ2/4kVxGBPbtaWf53AQdpOdusuPkyR4g0JFEHPZ2hhKg8SQHk6XYHuR0nW4TN7ZyxISeRE5hJ4BxrJJad/fyZW6ZSxAReNoQa7buVBsVzI9GPPJgqughv9T43tX4Tp1ZiLeH/SG8cGn9u+jEi2fV8zlUySbYAxOO6+9mQnnChUzF9xCuOiEBkOQgF+vBFS9oxJZfUm/lYYiGsa3PY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3yRtdJHO233PGJEuYjnu7IkXllEcV2sMemYoHDg/gEyd7wI0hbZytj0zPEwz?=
 =?us-ascii?Q?6q6/T77+inokBFsqlH6ePdQ3qlCjtFAVvnWqRcNj/ouKGXt8POUPRnCQ6K34?=
 =?us-ascii?Q?OsJn+ILk+Lbk/S3tHMmlAU1EVQZ886lKiCh5wCD+jmM2kDSxXgCI285LI+jf?=
 =?us-ascii?Q?rnKh1nnhfrv4TpzCu5hep6purwy6/kX+EayhO6tSq65C0RPnAHFIgsYMYTfi?=
 =?us-ascii?Q?//j2XqrlSR9+xUcFybYwV/kOGR2J430YzL1tnaM3xjxr1KWMKVKT4q+g7qIZ?=
 =?us-ascii?Q?INhFGb7NOuMJIWO6JmOKispCBy+Pvqek26efEh2B6bjWtt2Wdx1iQwPEADPG?=
 =?us-ascii?Q?XYhzuLXeYOYKlg98SDqPGEK8/k7A9d0ArcJBTvdsNtFIuKLhDk9/JCoWJYkL?=
 =?us-ascii?Q?ZvTQ4BAg6MwpUbqfY+8ti1AAu/u/yhJN+6yEwRQzizKGYdOJ2CGZT5zRSUia?=
 =?us-ascii?Q?5/KIBxPAH4mHlPnNjKCCxnzhReMK2rsqOMwQ0kS0mc+fEWo2fxmDCTby5gcQ?=
 =?us-ascii?Q?TfQo+r5MWWjEnlCXleRPhzT1I+6kfDaxb9tzK1e/qd3oCvHw64nJN/AZAtzp?=
 =?us-ascii?Q?F9zdA8FUe8Ki21iwBQqua7auvxpJpjO7tkgZ2fav6+ekdVGhCnCr1S0gBMoz?=
 =?us-ascii?Q?pM/0RY2qAYmb4PZKJHdzrA0MTY3W8hWQNHEx3IfxcCDjre+f/2xRCZREyWdm?=
 =?us-ascii?Q?EfwiALx+TgMIc9lBO7Zd7TUl9EdjJSuyQf7+z0sN4ZJWJZdGONRVrhKd1Rr7?=
 =?us-ascii?Q?RGs066E97EUKMFab8GU5M6/2WAemylD8VdsOp3kSQ95SYk6GFIrnkCUsUApD?=
 =?us-ascii?Q?sQ6omRDa7TxswUAshl+4pkR+fZRUbL+/0K6OhSL5U8Q+YM68Q/k97YykU9Nr?=
 =?us-ascii?Q?BCSvP/p2jmDyTgJNg9tTUgh9dOSP5yUNw73nKQB1i2g7vhRGJ5ooErxnG/jL?=
 =?us-ascii?Q?sjC/ZVbyaZMvFwpe3t1KTWeVC3MaJOBgHq7RUJ9l/IcOS4OZa04Ddjia6Kp5?=
 =?us-ascii?Q?9+EbwNTQnkXufNkFMu3MYrEIpR3Y4LrX89eltLzU9fB5V4TR3+DLnjBagJcz?=
 =?us-ascii?Q?ic7zCvHQgiBAoK4NXjqJEFC0AW4k8pYl4jPbIGjgK0JafcEN7LIX5icU9zUd?=
 =?us-ascii?Q?DLttaQHfrX0pYbjjqVT/78X3728dm9yZMYnLuCMZ3M4mK4f5nvDX6PDitMn1?=
 =?us-ascii?Q?FgM0vcJWwRXVVce6LEqxupY8rlX2a4kEx6vE9b9IdSde0P+4qzSVrSDr16JR?=
 =?us-ascii?Q?Z/X2Y56KgJvs6Ru9eSvEUWBf6+iYqO6SIyno4NEOsKohEy6MRl8jjnzQBUtm?=
 =?us-ascii?Q?oHH7k5/kaSv6qQxs/Y6tPKLsrMrxChL+QPxA5LB+6rLnRB6nULGiuSGRDcfe?=
 =?us-ascii?Q?hGsKBiTrm1Twsdl9Kgzr6q2TAd3nVbqp340qwAfPmLXrrANrPWJU7G5qBZGQ?=
 =?us-ascii?Q?MetWz6hq1NsJRX7JKuH0N5o8HNC7BDVDHfeOm1tOrhdU1/9mvonAgS2WfFuo?=
 =?us-ascii?Q?8OIyUvDHo19NyINbD7tEEzXLbIUmN1KXu7O3r63o8X6ZQ+w+hGcZXiu/8GNV?=
 =?us-ascii?Q?OHQgGBvnX5+w3i1nWwhO5H0278CLesKUpjDqoEHAW+TuBQogK9iYSDavNxkx?=
 =?us-ascii?Q?fG/eg3oYB6FHZdafZwFHfppgrggOCVIQoH1OVvVhkbemGivTyyMTAy15u3Rk?=
 =?us-ascii?Q?S4fWcvCB1tFKnm41W8+5f5R1habr5S/IlgevRv+x4OmZ8jhwqxhz3Y5Lrd/S?=
 =?us-ascii?Q?bvDjkJC1qA=3D=3D?=
X-Exchange-RoutingPolicyChecked: PHnsMfXhOtbvMKyDoNXHzqlLMEKhY5zzGsHTi5U5keemuHaaaEfvT9E1gf/u7fUZ/5uMo0xHC8PezYoc4aKP1mzi8LvgT7F2OJ5QZ4d0EDUDNSmH6GZ7OWTH2V9W1TlnIA7z/evGNP/JdX9T/EnOciia6WS3/vS/LtVeDMT6PbVLjivjxIatJQx4RNMusoS0CHhcUvqr9NVF4Iov8Qrf4vSDK8au7OYqq2hyymt5HEVg8rA1idJbPTzrj0QKYDlzY/P7+YdTgUsED1Pxzrmk8VZLyfCSD0nbaiDbZ9cSAtakTtebDjxz3WGBbRpjmHUGJa/AbPfej1PekIfDe9mVFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a8753681-4ddc-43e4-67c4-08df4f4863bf
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:04.2439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rJYx7CS2NkdCkCHFeAGa4ar7PgWU9jVaZLS7uGwAlMlj7NDXEW76J4JXze+zHSHjUnd/igmR/SHE0Vh4ji1L6g==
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

Add igt_drm_ras_nl_list_nodes() and igt_drm_ras_nl_list_error_counters()
on top of a common request helper that reads until the reply, the dump
end or the ACK, and records whether the kernel flagged the dump as
interrupted.

Enable message peeking so dump messages larger than a page are not
truncated.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 lib/igt_drm_ras_nl.c | 172 +++++++++++++++++++++++++++++++++++++++++++
 lib/igt_drm_ras_nl.h |  39 ++++++++++
 2 files changed, 211 insertions(+)

diff --git a/lib/igt_drm_ras_nl.c b/lib/igt_drm_ras_nl.c
index f7ee3e373..282648f55 100644
--- a/lib/igt_drm_ras_nl.c
+++ b/lib/igt_drm_ras_nl.c
@@ -398,6 +398,7 @@ static void reset_drm_ras_nl_context(struct igt_drm_ras_nl_context *ctx)
 	ctx->event_received = false;
 	ctx->family_id = -1;
 	ctx->subscribed_grp_id = -1;
+	ctx->dump_interrupted = false;
 }
 
 void igt_drm_ras_nl_cleanup(struct igt_drm_ras_nl_context *ctx)
@@ -424,6 +425,8 @@ int igt_drm_ras_nl_init(struct igt_drm_ras_nl_context *ctx)
 	if (!ctx->sock)
 		return -ENOMEM;
 
+	nl_socket_enable_msg_peek(ctx->sock);
+
 	if (genl_connect(ctx->sock) < 0) {
 		igt_warn("Failed to connect to Generic Netlink\n");
 		igt_drm_ras_nl_cleanup(ctx);
@@ -657,3 +660,172 @@ int igt_drm_ras_nl_wait_for_error_report_event(struct igt_drm_ras_nl_context *ct
 
 	return 0;
 }
+
+struct request_state {
+	struct igt_drm_ras_nl_context *ctx;
+	bool done;
+	int error;
+};
+
+static int request_done_cb(struct nl_msg *msg, void *arg)
+{
+	struct nlmsghdr *nlh = nlmsg_hdr(msg);
+	struct request_state *st = arg;
+
+	/* A dump that fails reports its errno in the NLMSG_DONE payload */
+	if (nlh->nlmsg_type == NLMSG_DONE && nlmsg_datalen(nlh) >= sizeof(int))
+		st->error = *(int *)nlmsg_data(nlh);
+	st->done = true;
+
+	return NL_STOP;
+}
+
+static int request_error_cb(struct sockaddr_nl *nla, struct nlmsgerr *err, void *arg)
+{
+	struct request_state *st = arg;
+
+	st->error = err->error;
+	st->done = true;
+
+	return NL_STOP;
+}
+
+static int request_dump_intr_cb(struct nl_msg *msg, void *arg)
+{
+	struct request_state *st = arg;
+
+	st->ctx->dump_interrupted = true;
+
+	return NL_OK;
+}
+
+/* Send @cmd and feed each reply to @parse until the reply, dump or ACK completes */
+static int request(struct igt_drm_ras_nl_context *ctx, uint8_t cmd, int flags,
+		   int node_attr, uint32_t node_id, nl_recvmsg_msg_cb_t parse, void *arg)
+{
+	struct request_state st = { .ctx = ctx };
+	struct nl_msg *msg;
+	struct nl_cb *cb;
+	int ret;
+
+	if (!ctx || !ctx->sock || ctx->family_id < 0)
+		return -EINVAL;
+
+	msg = nlmsg_alloc();
+	cb = nl_cb_alloc(NL_CB_DEFAULT);
+	if (!msg || !cb ||
+	    !genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, ctx->family_id, 0,
+			 flags | NLM_F_ACK, cmd, DRM_RAS_FAMILY_VERSION) ||
+	    (node_attr && nla_put_u32(msg, node_attr, node_id))) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	nl_cb_set(cb, NL_CB_VALID, NL_CB_CUSTOM, parse, arg);
+	nl_cb_set(cb, NL_CB_FINISH, NL_CB_CUSTOM, request_done_cb, &st);
+	nl_cb_set(cb, NL_CB_ACK, NL_CB_CUSTOM, request_done_cb, &st);
+	nl_cb_set(cb, NL_CB_DUMP_INTR, NL_CB_CUSTOM, request_dump_intr_cb, &st);
+	nl_cb_err(cb, NL_CB_CUSTOM, request_error_cb, &st);
+
+	ctx->dump_interrupted = false;
+
+	ret = nl_send_auto(ctx->sock, msg);
+	while (ret >= 0 && !st.done)
+		ret = nl_recvmsgs(ctx->sock, cb);
+
+	ret = st.error ?: (ret < 0 ? normalize_nl_error(ret) : 0);
+out:
+	nlmsg_free(msg);
+	nl_cb_put(cb);
+	return ret;
+}
+
+struct node_list {
+	igt_drm_ras_node_fn fn;
+	void *data;
+};
+
+static int node_cb(struct nl_msg *msg, void *arg)
+{
+	struct nlattr *tb[DRM_RAS_A_NODE_ATTRS_MAX + 1];
+	struct igt_drm_ras_node node = {};
+	struct node_list *list = arg;
+
+	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_NODE_ATTRS_MAX, NULL) ||
+	    !tb[DRM_RAS_A_NODE_ATTRS_NODE_ID] || !tb[DRM_RAS_A_NODE_ATTRS_NODE_TYPE])
+		return NL_SKIP;
+
+	node.id = nla_get_u32(tb[DRM_RAS_A_NODE_ATTRS_NODE_ID]);
+	node.type = nla_get_u32(tb[DRM_RAS_A_NODE_ATTRS_NODE_TYPE]);
+	if (tb[DRM_RAS_A_NODE_ATTRS_DEVICE_NAME])
+		nla_strlcpy(node.device_name, tb[DRM_RAS_A_NODE_ATTRS_DEVICE_NAME],
+			    sizeof(node.device_name));
+	if (tb[DRM_RAS_A_NODE_ATTRS_NODE_NAME])
+		nla_strlcpy(node.node_name, tb[DRM_RAS_A_NODE_ATTRS_NODE_NAME],
+			    sizeof(node.node_name));
+
+	list->fn(&node, list->data);
+
+	return NL_OK;
+}
+
+/**
+ * igt_drm_ras_nl_list_nodes - Call @fn for each registered DRM RAS node
+ * @ctx: initialized DRM RAS netlink context
+ * @fn: called once per node
+ * @data: passed to @fn
+ *
+ * Returns: 0 on success, negative errno otherwise.
+ */
+int igt_drm_ras_nl_list_nodes(struct igt_drm_ras_nl_context *ctx,
+			      igt_drm_ras_node_fn fn, void *data)
+{
+	struct node_list list = { fn, data };
+
+	return request(ctx, DRM_RAS_CMD_LIST_NODES, NLM_F_DUMP, 0, 0, node_cb, &list);
+}
+
+struct error_counter_list {
+	igt_drm_ras_error_counter_fn fn;
+	void *data;
+};
+
+static int error_counter_cb(struct nl_msg *msg, void *arg)
+{
+	struct nlattr *tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_MAX + 1];
+	struct error_counter_list *list = arg;
+	struct igt_drm_ras_error_counter counter = {};
+
+	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_ERROR_COUNTER_ATTRS_MAX, NULL) ||
+	    !tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID] ||
+	    !tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_VALUE])
+		return NL_SKIP;
+
+	counter.id = nla_get_u32(tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
+	counter.value = nla_get_u32(tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_VALUE]);
+	if (tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_NAME])
+		nla_strlcpy(counter.name, tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_NAME],
+			    sizeof(counter.name));
+
+	list->fn(&counter, list->data);
+
+	return NL_OK;
+}
+
+/**
+ * igt_drm_ras_nl_list_error_counters - Call @fn for each error counter of a node
+ * @ctx: initialized DRM RAS netlink context
+ * @node_id: error-counter node ID
+ * @fn: called once per error counter
+ * @data: passed to @fn
+ *
+ * Returns: 0 on success, negative errno otherwise.
+ */
+int igt_drm_ras_nl_list_error_counters(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				       igt_drm_ras_error_counter_fn fn, void *data)
+{
+	struct error_counter_list list = { fn, data };
+
+	return request(ctx, DRM_RAS_CMD_GET_ERROR_COUNTER, NLM_F_DUMP,
+		       DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID, node_id, error_counter_cb, &list);
+}
diff --git a/lib/igt_drm_ras_nl.h b/lib/igt_drm_ras_nl.h
index 46d31599d..4980904f8 100644
--- a/lib/igt_drm_ras_nl.h
+++ b/lib/igt_drm_ras_nl.h
@@ -62,8 +62,43 @@ struct igt_drm_ras_nl_context {
 
 	/** @subscribed_grp_id: Multicast group ID currently subscribed to, or -1 if none */
 	int subscribed_grp_id;
+
+	/** @dump_interrupted: Set when the kernel flagged the last dump as interrupted */
+	bool dump_interrupted;
+};
+
+#define IGT_DRM_RAS_NAME_LEN 64
+
+/**
+ * struct igt_drm_ras_node - DRM RAS node
+ */
+struct igt_drm_ras_node {
+	/** @id: Node ID */
+	uint32_t id;
+	/** @type: Node type (enum drm_ras_node_type) */
+	uint32_t type;
+	/** @device_name: Name of the device the node belongs to */
+	char device_name[IGT_DRM_RAS_NAME_LEN];
+	/** @node_name: Name of the node */
+	char node_name[IGT_DRM_RAS_NAME_LEN];
 };
 
+/**
+ * struct igt_drm_ras_error_counter - DRM RAS error counter
+ */
+struct igt_drm_ras_error_counter {
+	/** @id: Error ID */
+	uint32_t id;
+	/** @name: Error name */
+	char name[IGT_DRM_RAS_NAME_LEN];
+	/** @value: Counter value */
+	uint32_t value;
+};
+
+typedef void (*igt_drm_ras_node_fn)(const struct igt_drm_ras_node *node, void *data);
+typedef void (*igt_drm_ras_error_counter_fn)(const struct igt_drm_ras_error_counter *counter,
+					     void *data);
+
 void igt_drm_ras_nl_cleanup(struct igt_drm_ras_nl_context *ctx);
 int igt_drm_ras_nl_init(struct igt_drm_ras_nl_context *ctx);
 int igt_drm_ras_nl_get_error_counter(struct igt_drm_ras_nl_context *ctx);
@@ -72,5 +107,9 @@ int igt_drm_ras_nl_set_error_threshold(struct igt_drm_ras_nl_context *ctx);
 int igt_drm_ras_nl_subscribe_error_report(struct igt_drm_ras_nl_context *ctx,
 					  const char *notify_group_name);
 int igt_drm_ras_nl_wait_for_error_report_event(struct igt_drm_ras_nl_context *ctx, int timeout_ms);
+int igt_drm_ras_nl_list_nodes(struct igt_drm_ras_nl_context *ctx,
+			      igt_drm_ras_node_fn fn, void *data);
+int igt_drm_ras_nl_list_error_counters(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				       igt_drm_ras_error_counter_fn fn, void *data);
 
 #endif /* IGT_DRM_RAS_NL_H */
-- 
2.56.0

