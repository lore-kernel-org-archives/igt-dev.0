Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD38D606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CopHZIs4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E88710E354;
	Tue,  1 Dec 2026 01:22:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4930B10E0E2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087670; x=1827623670;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=rYFbg1NDHWBp/wZgkSv5P3d/rAMdieLfdeCzm3XwV14=;
 b=CopHZIs47YK3efbYe3nyUXNKM8yGg3lMyr+ULYdBwY+oCmTZrdYDJehP
 799U2lJmn36kDt7MmzHHTonT0uuxbS5th7MSJDzOYBg3EqIamHP7CdRki
 0ZK//91HSLbiBixy3jztgc4wCibn53K7UETgvDgV5VpJ4DJd8OkDfMZxN
 CbQzUdsHpxeyT3YFOh0rZX2fOmjr9Rm2EUOqjofOsVy0Hpcv1un+vGwPq
 +LEBMTedj/UKqnjCMF67wCkSKuJsZjBkVl4W92MmgFYEgSh7GKXf1FoNr
 A1sld1nLDxoyOaDBa34aILs6q4IipqdfmbMzM6WKbU2mg5XjKg9MlLUjo A==;
X-CSE-ConnectionGUID: 73fObmnVSP6Dgs9rRxoIRg==
X-CSE-MsgGUID: cSCw34AwQZOQBxUAwHfa3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5008988"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5008988"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:29 -0800
X-CSE-ConnectionGUID: Irq10im3RE6Pq19LMS4Jlg==
X-CSE-MsgGUID: qNRrHkozTjOeW12b5d/7Fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13218686"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:28 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hBnnqqCwjD3nmyukZKn+eeGCD81zFarV0WE7BM3xB+O/LO/lAWGBiy8zzrY0Dwx4u74gU43IZD/sl9MfoAVfDKQEE0uFvcj8opVJCsxnqJZAhBy0r2hQupuXUDfZFxknopPJBWIrnfjIUyHsVzl4xdntvNb5/whtOxG7v19xoSuV30Vs23+ki+tb25soz5OCShtWWYY8NpB/mSVySd9KA6O+h3lDpKEA6tEz5d2VwINzfrZ7QWkfUq6s+X5sQ4mCojkt9TSRo31JiTS9ouO+CHuwl0ZjUXML4y76TYrvnhNzpKbrO6Ybaf5VQBpdWQbO5KbyrON1pZjwobUYnd0xPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rYFbg1NDHWBp/wZgkSv5P3d/rAMdieLfdeCzm3XwV14=;
 b=h3bsjWJW0qQ83e4k76O/mMOXVSr3xHghrjUGv5bK21/k+KWXcZ0nFPQpuC9PXI/7uZ6ML7y4H315dVRFxdA1vOA50XqvJfo7pRUX1VrzZ/6IosAqIKKTnUfAMPr+LwbZpQrWT0k1SgWbkyZszbpHIfvYMXLPdjntt/gtqEBAN1btYqUyblEucn2OsL0aJGXTAna9yPgNT7ACZVqUemVDwCYnycWJFrqXzRWf4LOox6zXhFpCRycTy3gVZuMCFvvmJuFEQVc+dLdA6EC1bSjawjKn0lw0CXrvamo69q9l83dxjTnx6p+psAb21TcTMirCSUd2GhWvl4pPqpmd48sdaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:22 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:22 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 08/11] drm-uapi/drm_ras: Sync with kernel for retired
 pages
Date: Mon, 30 Nov 2026 20:14:03 -0500
Message-ID: <913d9611105f972ab72237cd10d71de72d93e692.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0053.namprd05.prod.outlook.com
 (2603:10b6:a03:c0::29) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 5363ee36-df27-439e-5014-08df4f486e9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|3023799007|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: ZqBUjqzUfEZ2Ds1AT04Kk6A5kwaEi6JywTc0WiXs7dvqOLXM6D3hqtkVdb1KLHqnleYB3M5yGBWkuN75+2NWGdSGRizBw8iWMQmVO3N2PwDC6Zyc4Z+mULbFbaOOX8rVe+K2a4AEu3X4CPQCTK+nqpQU/fAnh4qQ2nJPm/IOLZjI/Hq8oqQUfcov3n6Oe9sD9+BC3Q8luvnOrGENOa8drtqw1Hr89dqwIQZt/EMcBPgllfOfmxF5lR2FwizqtXZaGJH3Sh/nf++V5OVJbXa8En7TJyT4ydt73+IPX7YmSv5Luz3qikbCeJcIZ0dm8G2fFgap5RpMZ2w9SR90uEqGThCn9zt0RaRFmspLQFWKNIKx6+/YJWdvnW0eplJZS4WVQt0/XuhfzikAZR3r68k1/8k/yU+eb93SWkbeEG90FLa6Q5fgrBBHEggio5lQwu6Vs7F2QxF4910zINq2yv7NwXodS4W29dZ1wV1QE7bvbCSSK3MWlLhuaPPurXEeU6GE0D/zaSub/2RXaip/93yiywJy6byJxMWiONQQKfoBv8uOnw6F3fvDj/5XJqD9xnzrYXeUimTwuwlf/hCcXbX9bt+CsnzJko6z3zPGGRjAimt/E5v0tmBFi2aEGAADd4BJx/Zcyh65LblJ8FEHpn5GyS42xG3rUi66Nl9KP67DRls=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(3023799007)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rM40Y3A+0JbRhNC6DpA/WQQ/30p264DwZrMDClZg5FgxjlFtQenImitD1pVk?=
 =?us-ascii?Q?k1nkkYF1dmebExQWIOFvA67mTp8O30sUZEgr7+l1uhM/VB94C70Bhmhzfbj/?=
 =?us-ascii?Q?IVkoIftb12wqas5CqzeOgdmZxHedAJp+wYCNEhijeCMTQQjogdPeSM1UeY2n?=
 =?us-ascii?Q?Ha8jz76wajhUMC6t2DCYbnMBcyv7NuCTkoGn0pjI+50FQyA+FCtcowEC4CBC?=
 =?us-ascii?Q?s24aK2Nxe7bl375TDziGwimp2++trWQZtGS2TiBfsgkPbu7MYBnQwmoWBzfY?=
 =?us-ascii?Q?B385K7nP8sGCYCZojYQ9qgNioPG3Un6/0rvVO9KI2Tx730l1cfNoup1PPSrk?=
 =?us-ascii?Q?LAX7W5iwzdLewhWluMDaVRiE8ifWXdzzqi4RiFrA1bwIRZbQfvT/7B5yl+Zm?=
 =?us-ascii?Q?b0Z6wKAV+ZhVBBW0UAELRem9LuewNA3d5w3sZpMw9dXf2QHIumnXW+Jtu+A1?=
 =?us-ascii?Q?AUAZ8BnDEjmPFH4wkDr4oudBy8qjQ8uZWDrNs2ODjpT4Dx60gsSnEAfoysc/?=
 =?us-ascii?Q?+WQTJuIfux18CfavN0G3lnC5YH1gwyxqQ8zELEeRyMsNymdIk41goiq4Jr5u?=
 =?us-ascii?Q?fnAc0gDXdXEhecWhc0u5s5diZRZETBuDOvNRQvni0N2PArrmhKF/qKD9dcEu?=
 =?us-ascii?Q?8G7t55sPtFWdgTgBLDTPnk81Bxp1eJrXlJc5nOPM5Gt1pJojLM4jCWLWxmL0?=
 =?us-ascii?Q?ivmaXnH31bPjMiBKQ7eeMyrY2WGK/YVFC6ws4ycyRW9nFgQFcFfOdT1SWblu?=
 =?us-ascii?Q?aQdaD9dD9nLMAxwjxH+iS7t7JKB+E9pTiQUIXmJIxZLSTJFBkYySWAm621HC?=
 =?us-ascii?Q?r/E5CkmfgkuOoFCTjniwkLiX3cPwcvDqMRSgfs3g2Bth3Ta2DngfxlCJv91N?=
 =?us-ascii?Q?zfcJFJq03Wbi1ROijnqjrTfiIpzmjnDD58FMjV0mxZa0Y0lXBltCzglEAhFs?=
 =?us-ascii?Q?DS14QlWfqyk7oVdgQckK8GYug6cHo7UgGvoZgQcuXs5/Q8J7NaawM6AYi5bW?=
 =?us-ascii?Q?b90uwI/0WHgemew5v/8aYpd++Lm44fLNCO3k46NTnoMtZHeyyENIUcpbGEM5?=
 =?us-ascii?Q?hol9yYX/v6HGqLEB43DMB29+wBhT1uOlWiV19lGSoQMtb0wc9zmx8Q5GK4IG?=
 =?us-ascii?Q?RSFLuTTJniHXAc7NXg1e+SBo5yYtJYdiDxKIwT97xqoB24Y5OoDKwza/Pifx?=
 =?us-ascii?Q?kpbGw0rS+Gc21BPFgY7rD0gDScjJVC6Rnb9L3ouCempmRjGLeGt/h+9JVo6C?=
 =?us-ascii?Q?6snF5xiSHnj6y4naz+cXDuFFgp/ozWYyTkFgIejZKZoGB05Fg1p1XhdT249O?=
 =?us-ascii?Q?F7U/LgA4EBq+2JuajJxgu3Lz4POzOKyS9RjK7vEqAYurrNXqLXa5UxnEoGOm?=
 =?us-ascii?Q?nXEHPbUVBZbYHxxNzpHozX1alsPyJXOUqBF04Ov+wUrsOsS0mxdm7WZ4bI5A?=
 =?us-ascii?Q?8pv7LZ3eWRMdhJuRjszMNZlPZIDGgv2/BH1WL1OdOg4oRBKrIjBy4ACAvOpX?=
 =?us-ascii?Q?aTPk5sNHPGLh8hEzjS08fF2WzOxXxBCzWj5Azrpq/K/SSOxak4IwY/e3LT7I?=
 =?us-ascii?Q?JVEMvRQ556AMDNF86PK7e6dGjwZX62kWdcicRM9NfsElGvL1UA7SjP+2LUC1?=
 =?us-ascii?Q?18S1NJ5oJAfO0WzCxz3dnXNntNnzFmExgOmptC70BBoBYr8ZbMS9h7G8xpxv?=
 =?us-ascii?Q?IGHAwXQFL9OEEObpPq5BtmC8D9PTpHmXSQAznjpkP1QRc174yLNLxSvmEDoH?=
 =?us-ascii?Q?6W8POLICcw=3D=3D?=
X-Exchange-RoutingPolicyChecked: mO9SODeYYb5ENw28aXoJFPidY2pZOs4xj+rZSbLJNyViylXUzL6nsjmHng32uimt6csS/5sWLDFSw5JowTRb+6OgOFRvMXiVGn+IF595YZr59u7MAhxkJTVwpYEV1vsiGZQYSDKxDn6Q2ns5yv/kkbNcCarzQM4Zu2iMrye9tpqWfo/ELw4xC+lmlyhpdUqLN1tVBesKR3n0siDDQG4649ufPPtQ58LO0getIdFL+zzYLtFdvHqW1yXrmcHPpk9XTbyiJd/m/NVsqAzLr4fJ+Q9mf7uY87XS+R/GMZ/R5khdzk7+uzl4S6sWoLJGmqhO58uc8VVxBeMOKwdZsHF1qA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5363ee36-df27-439e-5014-08df4f486e9d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:22.3831 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oH64aOz+ru+d2noab4y1Q8Eoie7vwQMrsWWCvNS7flPlqyuNHGc28On461ISM8VGk4YDn41WqaV9QXouhca9Mw==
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

Add the retired-pages node type, its attributes and the
get-retired-pages and get-retired-pages-info commands from the drm-ras
retired pages series. To be replaced by a sync with the upstream commit
once it lands.

v3:
 - Generate the header with make headers_install (Zack).

v4:
 - Regenerate for the kernel v6, which documents each status value.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 include/drm-uapi/drm_ras.h | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/include/drm-uapi/drm_ras.h b/include/drm-uapi/drm_ras.h
index 71b342bc5..8fbce20ff 100644
--- a/include/drm-uapi/drm_ras.h
+++ b/include/drm-uapi/drm_ras.h
@@ -12,12 +12,14 @@
 
 /*
  * Type of the node. The error-counter nodes expose reliability counters for a
- * hardware/software component, and telemetry nodes expose an interface for
- * reading and writing telemetry values to a device.
+ * hardware/software component, telemetry nodes expose an interface for reading
+ * and writing telemetry values to a device, and retired-pages nodes list the
+ * memory pages that have been taken out of service.
  */
 enum drm_ras_node_type {
 	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
 	DRM_RAS_NODE_TYPE_TELEMETRY,
+	DRM_RAS_NODE_TYPE_RETIRED_PAGES,
 };
 
 /*
@@ -28,6 +30,21 @@ enum drm_ras_telemetry_field_mode {
 	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
 };
 
+/**
+ * enum drm_ras_retired_page_status - Status of a retired page.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_RETIRED: The page is reserved and out of
+ *   service.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_PENDING: The retirement is queued, but the
+ *   reservation is not complete yet.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_FAILED: The reservation failed, and the page
+ *   may still be in use.
+ */
+enum drm_ras_retired_page_status {
+	DRM_RAS_RETIRED_PAGE_STATUS_RETIRED = 1,
+	DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
+	DRM_RAS_RETIRED_PAGE_STATUS_FAILED,
+};
+
 enum {
 	DRM_RAS_A_NODE_ATTRS_NODE_ID = 1,
 	DRM_RAS_A_NODE_ATTRS_DEVICE_NAME,
@@ -73,6 +90,17 @@ enum {
 	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
 };
 
+enum {
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID = 1,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES,
+
+	__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX = (__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX - 1)
+};
+
 enum {
 	DRM_RAS_CMD_LIST_NODES = 1,
 	DRM_RAS_CMD_GET_ERROR_COUNTER,
@@ -83,6 +111,8 @@ enum {
 	DRM_RAS_CMD_TELEMETRY_GET,
 	DRM_RAS_CMD_TELEMETRY_SET,
 	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
+	DRM_RAS_CMD_GET_RETIRED_PAGES,
+	DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
 
 	__DRM_RAS_CMD_MAX,
 	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
-- 
2.56.0

